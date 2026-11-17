local FriendModel = FriendController:GetModel()
local TeamModel = TeamController:GetModel()
local TeamHallController = require("BluePrints.UI.WBP.TeamHall.TeamHallController")

local function ToInteger(Value)
  if type(Value) == "number" then
    return math.tointeger(Value)
  end
  if type(Value) ~= "string" or not string.match(Value, "^%d+$") then
    return nil
  end
  return math.tointeger(tonumber(Value))
end

local function IsSameInteger(Left, Right)
  local LeftInteger = ToInteger(Left)
  local RightInteger = ToInteger(Right)
  return nil ~= LeftInteger and LeftInteger == RightInteger
end

local Component = {}

function Component:ResetTeamHallHeadMenuRequest()
  self.TeamHallMenuAvatarRequestVersion = (self.TeamHallMenuAvatarRequestVersion or 0) + 1
  self.bTeamHallMenuAvatarRequesting = false
  self.TeamHallMenuAvatarInfo = nil
  if self.Head_Anchor and self.Head_Anchor:IsOpen() then
    self.Head_Anchor:Close()
  end
end

function Component:InitComp(Owner, MemberInfo, Index, bAnim)
  self:ResetTeamHallHeadMenuRequest()
  self.MemberInfo = MemberInfo
  self.Owner = Owner
  self.Panel_Level:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Panel_Info:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Icon_Self:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self:UpdateTag()
  self:SetHeadState(self.MemberInfo.HeadState)
  self.Head_Team:SetHeadIconById(MemberInfo.HeadIconId, true)
  self.Head_Team:SetHeadFrame(MemberInfo.HeadFrameId)
  if TeamController:IsMobile() then
    self.Head_Anchor:SetPlacement(EMenuPlacement.MenuPlacement_BelowRightAnchor)
  end
  self.Head_Team:SetGamepadCursor()
  if self:CanOpenHeadMenu() then
    self.Head_Team:SetHoldUp(true)
    self.Head_Team:BindOnClickEvent(function()
      self:OnHeadClicked()
    end)
  end
  self:StopAllAnimations()
  self:PlayAnimation(self.Normal)
  if bAnim then
    self:PlayAnimation(self.Add)
  end
  self:UnbindAllFromAnimationFinished(self.Disagree)
  self:BindToAnimationFinished(self.Disagree, {
    self,
    function()
      self.ResetHeadTimer = self:AddTimer(0.1, function()
        self.MemberInfo.HeadState = TeamCommon.HeadState.Normal
        self:SetHeadState()
      end, false, 0, nil, true)
    end
  })
end

function Component:CanOpenHeadMenu()
  return not self.Owner.bBattle or self.MemberInfo and self.MemberInfo.bUseTeamHallPlayerMenu
end

function Component:OnHeadClicked()
  if self.MemberInfo and self.MemberInfo.bUseTeamHallPlayerMenu then
    self:OpenTeamHallHeadMenu()
    return
  end
  self.Head_Anchor:Open(true)
end

function Component:OpenTeamHallHeadMenu()
  if self.bTeamHallMenuAvatarRequesting then
    return
  end
  self.bTeamHallMenuAvatarRequesting = true
  local RequestVersion = self.TeamHallMenuAvatarRequestVersion
  local RequestUid = self.MemberInfo and self.MemberInfo.Uid
  TeamHallController:ResolveRecruitmentPlayerAvatarInfo(self.MemberInfo, function(AvatarInfo)
    if not IsValid(self) then
      return
    end
    if RequestVersion ~= self.TeamHallMenuAvatarRequestVersion then
      return
    end
    if not IsSameInteger(self.MemberInfo and self.MemberInfo.Uid, RequestUid) then
      return
    end
    self.bTeamHallMenuAvatarRequesting = false
    if not AvatarInfo then
      return
    end
    self.TeamHallMenuAvatarInfo = AvatarInfo
    self.Head_Anchor:Open(true)
  end)
end

function Component:SetHeadState(HeadState)
  if self.ResetHeadTimer and self:IsExistTimer(self.ResetHeadTimer) then
    self:RemoveTimer(self.ResetHeadTimer)
  end
  self.ResetHeadTimer = nil
  self.HeadState = HeadState or self.MemberInfo.HeadState
  if not self.HeadState then
    self.HeadState = TeamCommon.HeadState.Normal
  end
  if self.HeadState == TeamCommon.HeadState.Normal then
    self.WidgetSwitcher_State:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    return
  else
    self.WidgetSwitcher_State:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  end
  self:StopAllAnimations()
  if self.HeadState == TeamCommon.HeadState.VoteEnter then
    self.WidgetSwitcher_State:SetActiveWidgetIndex(0)
    self:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
    self:PlayAnimation(self.Agree)
  elseif self.HeadState == TeamCommon.HeadState.WaitingEnter then
    self.WidgetSwitcher_State:SetActiveWidgetIndex(2)
    self:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
    self:PlayAnimation(self.WaitLoop, 0, 0)
  elseif self.HeadState == TeamCommon.HeadState.Offline then
    self.WidgetSwitcher_State:SetActiveWidgetIndex(1)
    self:PlayAnimation(self.Disconnect)
  elseif self.HeadState == TeamCommon.HeadState.CantEnterDungeon then
    self.WidgetSwitcher_State:SetActiveWidgetIndex(4)
    self:PlayAnimation(self.UnableTeam)
  elseif self.HeadState == TeamCommon.HeadState.VoteRefused then
    self.WidgetSwitcher_State:SetActiveWidgetIndex(3)
    self:PlayAnimation(self.Disagree, 0, 1, EUMGSequencePlayMode.Forward, 1.0, false)
  end
end

function Component:OnAnimationFinishedComp(InAnim)
  if InAnim == self.Add then
    self.Owner:ProcessAddQueue()
  elseif InAnim == self.Quit then
    DebugPrint(DebugTag, LXYTag, "ProcessDelQueueInner  ", self.MemberInfo.Uid)
    self:StopAllAnimations()
    self:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self:RemoveFromParent()
    self.Owner.WB_Player:AddChild(self)
    self.Owner:ProcessDelQueue(self)
  elseif InAnim == self.Disagree then
    self.MemberInfo.HeadState = TeamCommon.HeadState.Normal
    self:SetHeadState()
  end
end

function Component:OnGetMenuContentComp(Anchor)
  if self.MemberInfo and self.MemberInfo.bUseTeamHallPlayerMenu then
    local AvatarInfo = self.TeamHallMenuAvatarInfo or self.MemberInfo.TeamHallMenuAvatarInfo
    if not AvatarInfo then
      return nil
    end
    return TeamHallController:OpenRecruitmentPlayerMenu(self, AvatarInfo, self.Head_Anchor)
  end
  if not self.Head_Team.bSelected then
    return
  end
  
  local function InitTeamKickBtn(Content, AvatarInfo)
    Content.Text = GText("UI_Team_Kick")
    
    function Content.Callback()
      TeamController:OpenKickMemberDialog(AvatarInfo, FriendController:GetView(self))
      self.Head_Anchor:Close()
    end
  end
  
  local function InitTeamLeaderTransBtn(Content, AvatarInfo)
    Content.Text = GText("UI_Team_Transfer")
    
    function Content.Callback()
      TeamController:SendTeamChangeLeader(AvatarInfo.Uid)
      self.Head_Anchor:Close()
    end
  end
  
  local function InitShowRecordBtn(Content, AvatarInfo)
    Content.Text = GText("UI_Chat_ShowRecord")
    
    function Content.Callback()
      if TeamModel:IsYourself(AvatarInfo.Uid) then
        PersonInfoController:OpenView()
      else
        TeamController:GetAvatar():CheckOtherPlayerPersonallInfo(AvatarInfo.Uid, nil, AvatarInfo)
      end
      self.Head_Anchor:Close()
    end
  end
  
  local function InitLeaveTeamBtn(Content, AvatarInfo)
    Content.Text = GText("UI_Team_Leave")
    
    function Content.Callback()
      TeamController:SendTeamLeave()
      self.Head_Anchor:Close()
    end
  end
  
  local function InitAddFriendBtn(Content, AvatarInfo)
    Content.Text = GText("UI_Friend_AddFriend")
    
    function Content.Callback()
      self.Head_Anchor:Close()
      FriendController:OpenAddFriendDialog(self, AvatarInfo)
    end
  end
  
  local Switch = {}
  if TeamModel:IsYourself(self.MemberInfo.Uid) then
    if TeamModel:GetTeam() then
      Switch = {InitLeaveTeamBtn, InitShowRecordBtn}
    else
      Switch = {InitShowRecordBtn}
    end
  else
    if TeamModel:IsTeamLeader(TeamModel:GetAvatar().Uid) then
      Switch = {
        InitTeamKickBtn,
        InitTeamLeaderTransBtn,
        InitShowRecordBtn
      }
    else
      Switch = {InitShowRecordBtn}
    end
    if not FriendModel:GetFriendDict()[self.MemberInfo.Uid] then
      table.insert(Switch, InitAddFriendBtn)
    end
  end
  if TeamModel:GetIsInOpenCoop() then
    Switch = {}
  end
  return ChatController:OpenPlayerBtnList(self, self.MemberInfo, Switch)
end

function Component:OnMenuOpenChangedComp(bOpen)
  if bOpen then
    self.Owner.bOpenBtnList = true
    self.Owner.OpenedUid = self.MemberInfo.Uid
    if self.Owner.OnBoardHeadMenuOpenChanged then
      self.Owner:OnBoardHeadMenuOpenChanged(true)
    end
    return
  end
  if self.Head_Team then
    self.Head_Team:PlayNormal()
  end
  if self.Owner.FocusUIByUid and TeamController:IsGamepad() then
    self.Owner:FocusUIByUid(self.Owner.OpenedUid)
  end
  if self.Owner.OnBoardHeadMenuOpenChanged then
    self.Owner:OnBoardHeadMenuOpenChanged(bOpen)
  end
  self.Owner.bOpenBtnList = false
  self.Owner.OpenedUid = nil
end

function Component:OnTeammateDelete()
  DebugPrint(DebugTag, LXYTag, "Quit  ", self.MemberInfo.Uid)
  self:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  self:PlayAnimation(self.Quit)
end

function Component:PlayMove(bReverse)
  DebugPrint(DebugTag, LXYTag, "PlayMove , MoveUI ", self.MemberInfo.Uid)
  self:UpdateTag()
  if bReverse then
    self:PlayAnimationReverse(self.Slide_Left)
  else
    self:PlayAnimationForward(self.Slide_Left)
  end
end

function Component:UpdateTag()
  local Uid = self.MemberInfo.Uid
  self.Index = self.MemberInfo.Index
  if self.Index then
    self.Tag_Team:Init(TeamModel:IsTeamLeader(Uid), self.Index, Uid)
  else
    self.Tag_Team:Init(false, 1, Uid)
  end
end

return Component
