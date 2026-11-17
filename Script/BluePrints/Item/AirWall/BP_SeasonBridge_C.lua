require("UnLua")
local M = Class({
  "BluePrints.Item.BP_CombatItemBase_C"
})
local DEFAULT_WALL_HEIGHT = 2000
local DEFAULT_WALL_THICKNESS = 100
local DEFAULT_WALL_DOWN_EXTEND = 200
local AIR_WALL_MATERIAL_PATH = "/Game/Asset/TA/Scene/Materials/AirWall/MI_AirWall_Plane.MI_AirWall_Plane"
local PLANE_MESH_PATH = "/Game/Asset/Scene/EN001_Ailixian/Common/Mesh/Mechanism/Cube1.Cube1"
local ENGINE_PLANE_SIZE = 100
local PLANE_OFFSET = 1
local TRIGGER_EXPAND = 500

function M:CommonInitInfo(Info)
  self.bBridgeCreated = false
  self.EndWallsEnabled = true
  self.bAirWallVisualsVisible = false
  self.AirWallMeshes = {}
  self.EndWallMeshes = {}
  self.AirWallDMMIs = {}
  M.Super.CommonInitInfo(self, Info)
  local BridgeData = self:GetBridgeData()
  if not BridgeData then
    print(_G.ErrorTag, "BP_SeasonBridge 空气墙生成失败：Bridge 未引用或 StartPoint/EndPoint/BridgeWidth 未配置", self:GetName())
    return
  end
  self:BuildAirWalls(BridgeData)
end

function M:OnActorReady(Info)
  M.Super.OnActorReady(self, Info)
  if not self.AirWallReady or not IsClient(self) and not IsStandAlone(self) then
    return
  end
  if not IsValid(self.Trigger) then
    return
  end
  self.Trigger.OnComponentBeginOverlap:Add(self, self.OnAirWallTriggerBegin)
  self.Trigger.OnComponentEndOverlap:Add(self, self.OnAirWallTriggerEnd)
  self:RefreshAirWallTriggerState()
end

function M:OnEnterState(NowStateId)
  self.Overridden.OnEnterState(self, NowStateId)
  self:ApplyBridgeState(NowStateId)
end

function M:GetDefaultStateId()
  return self.Data and self.Data.FirstStateId
end

function M:ApplyBridgeState(StateId)
  if StateId == self:GetDefaultStateId() then
    self:SetEndWallsEnabled(true)
  else
    self:OpenBridge()
  end
end

function M:OpenBridge()
  if not self.bBridgeCreated and IsValid(self.Bridge) and self.Bridge.StartAnim then
    self.bBridgeCreated = true
    self.Bridge:StartAnim()
  end
  self:SetEndWallsEnabled(false)
end

function M:SetEndWallsEnabled(bEnabled)
  self.EndWallsEnabled = bEnabled
  if self.EndWallBoxes then
    local Mode = bEnabled and ECollisionEnabled.QueryAndPhysics or ECollisionEnabled.NoCollision
    for _, Box in pairs(self.EndWallBoxes) do
      if IsValid(Box) then
        Box:SetCollisionEnabled(Mode)
      end
    end
  end
  self:RefreshAirWallVisuals()
end

function M:RefreshAirWallVisuals()
  local bHidden = not self.bAirWallVisualsVisible
  for _, Mesh in pairs(self.AirWallMeshes or {}) do
    if IsValid(Mesh) then
      Mesh:SetHiddenInGame(bHidden)
    end
  end
  local bEndHidden = bHidden or not self.EndWallsEnabled
  for _, Mesh in pairs(self.EndWallMeshes or {}) do
    if IsValid(Mesh) then
      Mesh:SetHiddenInGame(bEndHidden)
    end
  end
end

function M:IsLocalPlayerActor(Actor)
  if not (IsValid(Actor) and Actor.IsPlayer) or not Actor:IsPlayer() then
    return false
  end
  return Actor:IsLocallyControlled()
end

function M:SetAirWallVisualsVisible(bVisible)
  if self.bAirWallVisualsVisible == bVisible then
    return
  end
  self.bAirWallVisualsVisible = bVisible
  if bVisible then
    self:UpdateAirWallMaterial()
    self:AddTimer(0.05, self.UpdateAirWallMaterial, true, 0, "SeasonBridgeAirWallMaterial")
  else
    self:RemoveTimer("SeasonBridgeAirWallMaterial")
  end
  self:RefreshAirWallVisuals()
end

function M:UpdateAirWallMaterial()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if not self:IsLocalPlayerActor(Player) then
    return
  end
  local Loc = Player:K2_GetActorLocation()
  local Position = UE4.FLinearColor(Loc.X, Loc.Y, Loc.Z, 1.0)
  for _, DMMI in pairs(self.AirWallDMMIs or {}) do
    if IsValid(DMMI) then
      DMMI:SetVectorParameterValue("Position0", Position)
    end
  end
end

function M:OnAirWallTriggerBegin(OverlappedComponent, OtherActor)
  if not self:IsLocalPlayerActor(OtherActor) then
    return
  end
  self:SetAirWallVisualsVisible(true)
end

function M:OnAirWallTriggerEnd(OverlappedComponent, OtherActor)
  if not self:IsLocalPlayerActor(OtherActor) then
    return
  end
  self:SetAirWallVisualsVisible(IsValid(self.Trigger) and self.Trigger:IsOverlappingActor(OtherActor))
end

function M:RefreshAirWallTriggerState()
  local Player = UE4.UGameplayStatics.GetPlayerCharacter(self, 0)
  if not self:IsLocalPlayerActor(Player) then
    return
  end
  self:SetAirWallVisualsVisible(self.Trigger:IsOverlappingActor(Player))
end

function M:GetBridgeData()
  local Bridge = self.Bridge
  if not IsValid(Bridge) then
    return nil
  end
  local Ok, Data = pcall(function()
    local StartPoint = Bridge.StartPoint
    local EndPoint = Bridge.EndPoint
    if not IsValid(StartPoint) or not IsValid(EndPoint) then
      return nil
    end
    local Width = Bridge.BridgeWidth
    if not Width or Width <= 0 then
      return nil
    end
    return {
      StartLoc = StartPoint:K2_GetActorLocation(),
      EndLoc = EndPoint:K2_GetActorLocation(),
      Width = Width
    }
  end)
  if not Ok then
    return nil
  end
  return Data
end

function M:GetWallParam(Key, Default)
  local Value = tonumber(self.UnitParams and self.UnitParams[Key])
  if not Value or Value <= 0 then
    return Default
  end
  return Value
end

function M:BuildAirWalls(BridgeData)
  local StartLoc = BridgeData.StartLoc
  local EndLoc = BridgeData.EndLoc
  local HeightAbove = self:GetWallParam("WallHeight", DEFAULT_WALL_HEIGHT)
  local Thickness = self:GetWallParam("WallThickness", DEFAULT_WALL_THICKNESS)
  local DownExtend = self:GetWallParam("WallDownExtend", DEFAULT_WALL_DOWN_EXTEND)
  local Forward = FVector(EndLoc.X - StartLoc.X, EndLoc.Y - StartLoc.Y, 0)
  local Length = Forward:Size()
  if Length < 1 then
    print(_G.ErrorTag, "BP_SeasonBridge 空气墙生成失败：StartPoint 与 EndPoint 水平位置重叠", self:GetName())
    return
  end
  Forward:Normalize()
  local Rot = UE4.UKismetMathLibrary.MakeRotFromX(Forward)
  local Right = UE4.UKismetMathLibrary.GetRightVector(Rot)
  local HalfLen = Length * 0.5
  local HalfWidth = BridgeData.Width * 0.5
  local HalfThick = Thickness * 0.5
  local TopZ = math.max(StartLoc.Z, EndLoc.Z) + HeightAbove
  local BottomZ = math.min(StartLoc.Z, EndLoc.Z) - DownExtend
  local HalfHeight = (TopZ - BottomZ) * 0.5
  local CenterZ = (TopZ + BottomZ) * 0.5
  local CenterX = (StartLoc.X + EndLoc.X) * 0.5
  local CenterY = (StartLoc.Y + EndLoc.Y) * 0.5
  local SideExtent = FVector(HalfLen + HalfThick, HalfThick, HalfHeight)
  local SideOffsetX = Right.X * (HalfWidth + HalfThick)
  local SideOffsetY = Right.Y * (HalfWidth + HalfThick)
  local SideWallA = self:CreateAirWallBox(FVector(CenterX + SideOffsetX, CenterY + SideOffsetY, CenterZ), Rot, SideExtent)
  local SideWallB = self:CreateAirWallBox(FVector(CenterX - SideOffsetX, CenterY - SideOffsetY, CenterZ), Rot, SideExtent)
  local EndExtent = FVector(HalfThick, HalfWidth + Thickness, HalfHeight)
  local EndWallStart = self:CreateAirWallBox(FVector(StartLoc.X, StartLoc.Y, CenterZ), Rot, EndExtent)
  local EndWallEnd = self:CreateAirWallBox(FVector(EndLoc.X, EndLoc.Y, CenterZ), Rot, EndExtent)
  local TopExtent = FVector(HalfLen + HalfThick, HalfWidth + Thickness, HalfThick)
  local TopWall = self:CreateAirWallBox(FVector(CenterX, CenterY, TopZ + HalfThick), Rot, TopExtent)
  self.EndWallBoxes = {EndWallStart, EndWallEnd}
  self.KeepWallBoxes = {
    SideWallA,
    SideWallB,
    TopWall
  }
  local TriggerCenter = FVector(CenterX, CenterY, CenterZ + HalfThick)
  local TriggerExtent = FVector(HalfLen + HalfThick + TRIGGER_EXPAND, HalfWidth + Thickness + TRIGGER_EXPAND, HalfHeight + HalfThick + TRIGGER_EXPAND)
  self:SetupAirWallTrigger(TriggerCenter, Rot, TriggerExtent)
  if IsClient(self) or IsStandAlone(self) then
    self:BuildAirWallVisuals({
      Forward = Forward,
      Right = Right,
      Center = FVector(CenterX, CenterY, CenterZ),
      SideWidth = SideExtent.X * 2,
      EndWidth = EndExtent.Y * 2,
      Height = HalfHeight * 2,
      SideOffset = HalfWidth,
      EndOffset = HalfLen + HalfThick
    })
  end
  self.AirWallReady = true
  local StateId = self.StateId
  if not StateId or 0 == StateId then
    StateId = self:GetDefaultStateId()
  end
  self:ApplyBridgeState(StateId)
end

function M:CreateAirWallBox(Loc, Rot, Extent)
  local Box = self:AddComponentByClass(UE4.UBoxComponent:StaticClass(), false, UE4.FTransform(), false)
  if not IsValid(Box) then
    return nil
  end
  Box:SetCollisionProfileName("AirWall")
  Box:SetWorldScale3D(FVector(1, 1, 1))
  Box:SetBoxExtent(Extent, true)
  Box:K2_SetWorldLocationAndRotation(Loc, Rot, false, nil, false)
  return Box
end

function M:SetupAirWallTrigger(Loc, Rot, Extent)
  if not IsValid(self.Trigger) then
    print(_G.ErrorTag, "BP_SeasonBridge 缺少 Trigger 组件，空气墙面片不会自动显隐", self:GetName())
    return
  end
  self.Trigger:SetCollisionProfileName("OnlyPlayer")
  self.Trigger:SetGenerateOverlapEvents(true)
  self.Trigger:SetWorldScale3D(FVector(1, 1, 1))
  self.Trigger:SetBoxExtent(Extent, true)
  self.Trigger:K2_SetWorldLocationAndRotation(Loc, Rot, false, nil, false)
end

function M:BuildAirWallVisuals(Layout)
  local PlaneMesh = LoadObject(PLANE_MESH_PATH)
  local Material = LoadObject(AIR_WALL_MATERIAL_PATH)
  if not PlaneMesh or not Material then
    print(_G.ErrorTag, "BP_SeasonBridge 空气墙面片资源加载失败", self:GetName())
    return
  end
  local Forward = Layout.Forward
  local Right = Layout.Right
  local Backward = FVector(-Forward.X, -Forward.Y, 0)
  local Left = FVector(-Right.X, -Right.Y, 0)
  local Center = Layout.Center
  
  local function GetLocation(ForwardOffset, RightOffset)
    return FVector(Center.X + Forward.X * ForwardOffset + Right.X * RightOffset, Center.Y + Forward.Y * ForwardOffset + Right.Y * RightOffset, Center.Z)
  end
  
  local function GetVerticalPlaneRot(WidthDirection)
    return UE4.UKismetMathLibrary.MakeRotFromXY(WidthDirection, FVector(0, 0, 1))
  end
  
  local PlaneSpecs = {
    {
      Loc = GetLocation(0, Layout.SideOffset - PLANE_OFFSET),
      Rot = GetVerticalPlaneRot(Forward),
      Width = Layout.SideWidth
    },
    {
      Loc = GetLocation(0, -Layout.SideOffset + PLANE_OFFSET),
      Rot = GetVerticalPlaneRot(Backward),
      Width = Layout.SideWidth
    },
    {
      Loc = GetLocation(-Layout.EndOffset - PLANE_OFFSET, 0),
      Rot = GetVerticalPlaneRot(Left),
      Width = Layout.EndWidth,
      bEndWall = true
    },
    {
      Loc = GetLocation(Layout.EndOffset + PLANE_OFFSET, 0),
      Rot = GetVerticalPlaneRot(Right),
      Width = Layout.EndWidth,
      bEndWall = true
    }
  }
  for _, Spec in ipairs(PlaneSpecs) do
    local Mesh = self:CreateAirWallPlane(Spec.Loc, Spec.Rot, Spec.Width, Layout.Height, PlaneMesh, Material)
    if IsValid(Mesh) then
      table.insert(self.AirWallMeshes, Mesh)
      if Spec.bEndWall then
        table.insert(self.EndWallMeshes, Mesh)
      end
    end
  end
end

function M:CreateAirWallPlane(Loc, Rot, Width, Height, PlaneMesh, Material)
  local Plane = self:AddComponentByClass(UE4.UStaticMeshComponent:StaticClass(), false, UE4.FTransform(), false)
  if not IsValid(Plane) then
    return nil
  end
  Plane:SetCollisionEnabled(ECollisionEnabled.NoCollision)
  Plane:SetStaticMesh(PlaneMesh)
  Plane:SetMaterial(0, Material)
  local DMMI = Plane:CreateAndSetMaterialInstanceDynamic(0)
  if IsValid(DMMI) then
    table.insert(self.AirWallDMMIs, DMMI)
  end
  local Scale = FVector(1, Height / ENGINE_PLANE_SIZE, Width / ENGINE_PLANE_SIZE)
  local MeshRot = UE4.UKismetMathLibrary.ComposeRotators(FRotator(90, 0, 0), Rot)
  local Bounds = PlaneMesh:GetBoundingBox()
  local MeshCenter = (Bounds.Min + Bounds.Max) * 0.5
  local ScaledCenter = FVector(MeshCenter.X * Scale.X, MeshCenter.Y * Scale.Y, MeshCenter.Z * Scale.Z)
  local CenterOffset = UE4.UKismetMathLibrary.GreaterGreater_VectorRotator(ScaledCenter, MeshRot)
  Plane:SetWorldScale3D(Scale)
  Plane:K2_SetWorldLocationAndRotation(Loc - CenterOffset, MeshRot, false, nil, false)
  Plane:SetHiddenInGame(true)
  return Plane
end

return M
