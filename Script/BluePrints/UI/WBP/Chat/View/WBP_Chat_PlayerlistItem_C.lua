require("UnLua")
local ChatController = require("BluePrints.UI.WBP.Chat.ChatController")
local ChatModel = ChatController:GetModel()
local ChatCommon = require("BluePrints.UI.WBP.Chat.ChatCommon")
local PlayerMenuActionRegistry = require("BluePrints.UI.WBP.Chat.View.PlayerMenuActionRegistry")
local GuildBaseInfo = require("BluePrints.UI.WBP.Guild.Common.GuildBaseInfo")
local EMCache = require("EMCache.EMCache")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
M._components = {
  "BluePrints.UI.WBP.Chat.View.HeadAnchorComp"
}

function M:Construct()
  self.Button_Area.OnHovered:Add(self, self.BtnAreaOnHovered)
  self.Button_Area.OnUnhovered:Add(self, self.BtnAreaOnUnhovered)
  self.Button_Area.OnClicked:Add(self, self.BtnAreaOnClicked)
  self.Button_Area.OnPressed:Add(self, self.BtnAreaOnPressed)
  self.WBP_Com_ItemHead:BindOnClickEvent(function()
    if self._bSetUpEvent then
      self:OpenPlayerHeadMenu()
    else
      DebugPrint(LXYTag, WarningTag, "副本中途加入的人，没有AvatarInfo，无法做更多操作")
    end
  end)
end

function M:_InvalidateGuildHeadQuery()
  self._GuildHeadQueryToken = (self._GuildHeadQueryToken or 0) + 1
  self._GuildHeadQueryPending = false
  self._GuildHeadQueryUid = nil
end

function M:OpenPlayerHeadMenu()
  if not self._bSetUpEvent or not self.Head_Anchor then
    return
  end
  if not self.Content or not self.Content.IsGuild then
    self.Head_Anchor:Open(true)
    return
  end
  if self._GuildHeadQueryPending then
    return
  end
  local Content, OldInfo = self.Content, self._AvatarInfo
  local Uid = OldInfo and tonumber(OldInfo.Uid or OldInfo.Uuid)
  local Avatar = ChatController:GetAvatar()
  if not Uid or Uid <= 0 or not Avatar then
    return
  end
  self:_InvalidateGuildHeadQuery()
  local Token = self._GuildHeadQueryToken
  self._GuildHeadQueryPending = true
  self._GuildHeadQueryUid = Uid
  
  local function IsCurrent()
    if not IsValid(self) then
      return false
    end
    local CurrentInfo = self._AvatarInfo
    return self._GuildHeadQueryToken == Token and self._GuildHeadQueryUid == Uid and self.Content == Content and Content.IsGuild and Content.Data and tonumber(Content.Data.Uid) == Uid and CurrentInfo and tonumber(CurrentInfo.Uid or CurrentInfo.Uuid) == Uid and self._bSetUpEvent and ChatController:GetAvatar() == Avatar
  end
  
  local function Fail(Ret)
    if not IsCurrent() then
      return
    end
    self:_InvalidateGuildHeadQuery()
    UIManager(self):ShowError(Ret or ErrorCode.RET_FAIL, 1.0, "CommonToastMain")
  end
  
  Avatar:QueryGuildMemberInfo(function(Ret, MemberInfos)
    if not IsCurrent() then
      return
    end
    if Ret ~= ErrorCode.RET_SUCCESS then
      Fail(Ret)
      return
    end
    local MemberInfo = type(MemberInfos) == "table" and (MemberInfos[Uid] or MemberInfos[tostring(Uid)])
    local GuildId = type(MemberInfo) == "table" and tonumber(MemberInfo.GuildId)
    local MemberUid = type(MemberInfo) == "table" and tonumber(MemberInfo.Uid)
    if not GuildId or GuildId < 0 or MemberUid and MemberUid ~= Uid then
      Fail(ErrorCode.RET_FAIL)
      return
    end
    
    local function OpenMenu(GuildSimpleInfo)
      if not IsCurrent() then
        return
      end
      local CurrentInfo = self._AvatarInfo
      self:_InvalidateGuildHeadQuery()
      local Info = {}
      for Key, Value in pairs(MemberInfo) do
        Info[Key] = Value
      end
      for Key, Value in pairs(CurrentInfo) do
        Info[Key] = Value
      end
      Info.Uid = Uid
      Info.GuildId = GuildId
      Info.GuildSimpleInfo = GuildSimpleInfo
      Info.GuildName, Info.GuildLogoInfo, Info.GuildLogo = nil, nil, nil
      self._AvatarInfo = Info
      self:SetGuildFullInfo(nil, true, true)
      if GuildId > 0 then
        self._MenuConfig = {
          VisibleActionIds = PlayerMenuActionRegistry:BuildDefaultActionIds({AvatarInfo = Info, bIncludeGuildAction = false})
        }
      else
        self._MenuConfig = nil
      end
      self.Head_Anchor:Open(true)
    end
    
    if 0 == GuildId then
      OpenMenu(nil)
      return
    end
    Avatar:GetGuildSimpleInfo(function(SimpleRet, ServerInfo)
      if not IsCurrent() then
        return
      end
      if SimpleRet ~= ErrorCode.RET_SUCCESS then
        Fail(SimpleRet)
        return
      end
      local ResultGuildId = type(ServerInfo) == "table" and tonumber(ServerInfo.GuildId)
      if type(ServerInfo) ~= "table" or ServerInfo.GuildId ~= nil and ResultGuildId ~= GuildId or type(ServerInfo.Name) ~= "string" or ServerInfo.Name == "" then
        Fail(ErrorCode.RET_FAIL)
        return
      end
      local GuildSimpleInfo = GuildBaseInfo.New(ServerInfo)
      GuildSimpleInfo.GuildId = GuildId
      OpenMenu(GuildSimpleInfo)
    end, GuildId, true)
  end, {Uid}, true)
end

function M:_UpdateHeadClickableState()
  local Avatar = ChatController:GetAvatar()
  local Uid = self.Content and self.Content.Data and self.Content.Data.Uid
  if not Uid then
    return
  end
  Uid = Uid < 10000 and self.Content and self.Content.Data and self.Content.Data.RealUID or Uid
  local IsYourSelf = Uid == Avatar.Uid
  local isDungeonOrSettlement = not GWorld:GetAvatar():IsInDungeon() and GWorld.GameInstance.IsInTempScene and GWorld.GameInstance:IsInTempScene()
  if IsYourSelf and isDungeonOrSettlement then
    self.WBP_Com_ItemHead:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  else
    self.WBP_Com_ItemHead:SetVisibility(UIConst.VisibilityOp.Visible)
  end
end

function M:Destruct()
  self:_InvalidateGuildHeadQuery()
  self.Button_Area.OnHovered:Remove(self, self.BtnAreaOnHovered)
  self.Button_Area.OnUnhovered:Remove(self, self.BtnAreaOnUnhovered)
  self.Button_Area.OnClicked:Remove(self, self.BtnAreaOnClicked)
  self.Button_Area.OnPressed:Remove(self, self.BtnAreaOnPressed)
  self:RemoveReddotListen()
  self:RemoveEventListen()
end

function M:BP_OnEntryReleased()
  self:_InvalidateGuildHeadQuery()
  if IsValid(self.Season_Level) then
    self.Season_Level:SetLevelInfo(nil)
  end
  self:CleanUpAnchor()
end

function M:AddReddotListen(Uid, bGuild)
  self:RemoveReddotListen()
  if not Uid then
    self.ReddotName = nil
    self.Common_Subsize_Reddot_Num:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local SubTabType = bGuild and ChatCommon.SubTabType.Guild or ChatCommon.SubTabType.Friend
  self.ReddotName = ChatModel:GetPrivateChatParentName(SubTabType) .. tostring(Uid)
  ReddotManager.AddListenerEx(self.ReddotName, self, function(self, Count)
    if Count > 0 then
      self.Common_Subsize_Reddot_Num:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
      if Count >= ChatCommon.ReddotMaxCount then
        Count = ChatCommon.ReddotMaxCount .. "+"
      end
      self.Common_Subsize_Reddot_Num:SetNum(Count)
    else
      self.Common_Subsize_Reddot_Num:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end, nil, 1, EReddotType.Num)
end

function M:RemoveReddotListen()
  if not self.ReddotName then
    return
  end
  ReddotManager.RemoveListener(self.ReddotName, self)
  self.ReddotName = nil
end

function M:AddEventListen()
  self:RemoveEventListen()
  EventManager:AddEvent(EventID.OnTeamRecoveryStateChange, self, function(self, Eid, Type, PrevType)
    local TeamData = self.Content.Data
    if Type == UE4.ETeamRecoveryState.Dying and Eid == TeamData.Eid then
      self.TeamPlayer_Tag:SetDeadState(true)
    end
  end)
  EventManager:AddEvent(EventID.CharRecover, self, function(self, Eid)
    local TeamData = self.Content.Data
    if Eid == TeamData.Eid then
      self.TeamPlayer_Tag:SetDeadState(false)
    end
  end)
end

function M:RemoveEventListen()
  EventManager:RemoveEvent(EventID.OnTeamRecoveryStateChange, self)
  EventManager:RemoveEvent(EventID.CharRecover, self)
end

function M:StopAllBtnAnim()
  self:StopAnimation(self.Hover)
  self:StopAnimation(self.UnHover)
  self:StopAnimation(self.Press)
  self:StopAnimation(self.Click)
end

function M:BtnAreaOnHovered()
  if self.Content.bSelected then
    return
  end
  self:StopAllBtnAnim()
  self:PlayAnimation(self.Hover)
end

function M:BtnAreaOnUnhovered()
  if self.Content.bSelected then
    return
  end
  self:StopAllBtnAnim()
  self:PlayAnimation(self.UnHover)
end

function M:BtnAreaOnClicked()
  if self.Content.bSelected then
    return
  end
  self:Select()
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_large", nil, nil)
end

function M:BtnAreaOnPressed()
  if self.Content.bSelected then
    return
  end
  self:StopAllBtnAnim()
  self:PlayAnimation(self.Press)
end

function M:OnAnimationFinished(InAnim)
  if InAnim == self.UnHover and not self.Content.bSelected then
    self:PlayAnimation(self.Normal)
  end
end

function M:RefreshSelect(IsSelect)
  if IsSelect and self.Content.bSelected or not IsSelect and not self.Content.bSelected then
    return
  end
  if IsSelect then
    self:Select()
  else
    self:UnSelect()
  end
end

function M:UnSelect()
  self:StopAllBtnAnim()
  self:PlayAnimation(self.Normal)
  self.Text_PlayerName:SetColorAndOpacity(self.PlayerNameNormal)
  self.Content.bSelected = false
end

function M:Select(bSkipInputAreaState)
  if not self.Content.Data then
    return
  end
  if nil == bSkipInputAreaState and self.Owner then
    local Uid = self.Content and self.Content.Data and self.Content.Data.Uid
    bSkipInputAreaState = self.Owner._bGuildPrivateListRefreshing or self.Owner._GuildPrivateInitSelectedUid == Uid
  end
  self:StopAllBtnAnim()
  self:PlayAnimation(self.Click)
  self.Text_PlayerName:SetColorAndOpacity(self.PlayerNameSelect)
  self.Owner:OnPlayerListUISelected(self.Content, bSkipInputAreaState)
  self.Content.bSelected = true
end

function M:OnListItemObjectSet(Content)
  local Info = Content.Data and Content.Data.Info
  local bSamePendingPeer = self._GuildHeadQueryPending and self.Content == Content and Content.IsGuild and Content.Data and tonumber(Content.Data.Uid) == self._GuildHeadQueryUid and type(Info) == "table" and Info.HeadIconId and tonumber(Info.Uid or Info.Uuid) == self._GuildHeadQueryUid
  if not bSamePendingPeer then
    self:_InvalidateGuildHeadQuery()
  end
  if IsValid(self.Season_Level) then
    self.Season_Level:SetLevelInfo(nil)
  end
  Content.UI = self
  self.Owner = Content.Owner
  self.Content = Content
  self.IsEnter = Content.IsSelect
  self:SetNavigationRuleBase(EUINavigation.Down, Content.IsStopNavDown and EUINavigationRule.Stop or EUINavigationRule.Escape)
  if Content.IsGuild then
    self:OnListItemObjectSet_Guild()
    if self.Content.bSelected then
      local Uid = self.Content.Data and self.Content.Data.Uid
      local bSkipInputAreaState = self.Owner and (self.Owner._bGuildPrivateListRefreshing or self.Owner._GuildPrivateInitSelectedUid == Uid)
      self:Select(bSkipInputAreaState)
    else
      self:UnSelect()
    end
    self:_UpdateHeadClickableState()
    if self.Button_Area then
      self.Button_Area:SetVisibility(UIConst.VisibilityOp.Visible)
    end
    return
  end
  local CurrChannel = ChatModel:GetCurrentChannel()
  local Switch = {
    [ChatCommon.ChannelDef.InTeam] = self.OnListItemObjectSet_InTeam,
    [ChatCommon.ChannelDef.Friend] = self.OnListItemObjectSet_Friend
  }
  if Switch[CurrChannel] then
    Switch[CurrChannel](self)
  end
  if self.Content.bNotNeedClickBtn then
    self.Button_Area:SetVisibility(UIConst.VisibilityOp.Collapsed)
  else
    self.Button_Area:SetVisibility(UIConst.VisibilityOp.Visible)
  end
  if self.Content.bSelected then
    self:Select()
  else
    self:UnSelect()
  end
  self:_UpdateHeadClickableState()
end

function M:OnListItemObjectSet_League()
end

function M:OnListItemObjectSet_InTeam()
  local TeamData = self.Content.Data
  local Index = self.Content.Index
  self:RemoveReddotListen()
  self:RemoveEventListen()
  self:CleanUpAnchor()
  if self.Group_Close then
    self.Group_Close:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
  if nil == TeamData then
    self:_SetEmptyState(true)
    self.WBP_Com_ItemHead:SetHeadFrame(nil)
    self.Common_Subsize_Reddot_Num:SetVisibility(UIConst.VisibilityOp.Collapsed)
    return
  end
  local Name = TeamData.Nickname
  self.Text_PlayerName:SetText(Name)
  self.Num_Level:SetText(TeamData.Level)
  self:_SetEmptyState(false)
  self:_SetStar(nil)
  self:_SetHeadIcon(TeamData.HeadIconId)
  self.WBP_Com_ItemHead:SetHeadFrame(TeamData.HeadFrameId)
  self:_SetTeamIndexInfo(TeamData, Index)
  self:SetupAnchor(self.Head_Anchor, self.WBP_Com_ItemHead, TeamData, true)
  self.Common_Subsize_Reddot_Num:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self:AddEventListen()
  self.Group_Normal:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
end

function M:OnListItemObjectSet_Friend()
  local FriendData = self.Content.Data
  local Name = FriendData.Info.Nickname
  local Remark = FriendData.Remark and FriendData.Remark ~= "" and string.format("(%s)", FriendData.Remark) or ""
  self.Text_PlayerName:SetText(Name .. Remark)
  self.Num_Level:SetText(FriendData.Info.Level)
  self:_SetEmptyState(false)
  self:_SetStar(FriendData.Star)
  self:_SetHeadIcon(FriendData.Info.HeadIconId)
  self.WBP_Com_ItemHead:SetHeadFrame(FriendData.Info.HeadFrameId)
  self:_SetOnlineState(FriendData.Info)
  self:SetupAnchor(self.Head_Anchor, self.WBP_Com_ItemHead, FriendData.Info, true)
  self:AddReddotListen(FriendData.Info.Uid)
  if self.Group_Close then
    self.Group_Close:SetVisibility(UIConst.VisibilityOp.Collapsed)
  end
end

function M:OnListItemObjectSet_Guild()
  self:CleanUpAnchor()
  local Data = self.Content.Data or {}
  local Uid = Data.Uid
  local Info = Data.Info
  local Nickname = Info and Info.Nickname or tostring(Uid)
  self.Text_PlayerName:SetText(Nickname)
  self:_SetEmptyState(false)
  self:_SetStar(nil)
  local bHasHeadIcon = Info and Info.HeadIconId
  if bHasHeadIcon then
    if self.Num_Level and Info.Level then
      self.Num_Level:SetText(Info.Level)
    elseif self.Num_Level then
      self.Num_Level:SetText("")
    end
    self:_SetHeadIcon(Info.HeadIconId)
    self.WBP_Com_ItemHead:SetHeadFrame(Info.HeadFrameId)
    self:_SetGuildOnlineState(Info)
    self:SetupAnchor(self.Head_Anchor, self.WBP_Com_ItemHead, Info, true)
  else
    if self.Num_Level then
      self.Num_Level:SetText("")
    end
    self.WBP_Com_ItemHead:SetHeadIconEmpty(true)
    self.WBP_Com_ItemHead:SetHeadFrame(nil)
    if self.Group_OnlineState then
      self.Group_OnlineState:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
    if self.Group_TeamPlayerNum then
      self.Group_TeamPlayerNum:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
  self:AddReddotListen(Uid, true)
  if self.Group_Close then
    self.Group_Close:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
    self.Btn_Close.OnClicked:Clear()
    self.Btn_Close.OnClicked:Add(self, self._OnDeleteClicked)
  end
end

function M:_OnDeleteClicked()
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_btn_cancel", "", nil)
  local Uid = self.Content and self.Content.Data and self.Content.Data.Uid
  if not Uid then
    return
  end
  if EMCache:Get(ChatCommon.GuildSkipDelConfirmKey, true) == true then
    ChatController:DeleteGuildChat(Uid)
    return
  end
  local Params = {
    RightCallbackFunction = function(_, Data)
      if Data and Data.SelectHint and Data.SelectHint.IsSelected then
        EMCache:Set(ChatCommon.GuildSkipDelConfirmKey, true, true)
      end
      ChatController:DeleteGuildChat(Uid)
    end,
    LeftCallbackFunction = function()
    end
  }
  UIManager(self):ShowCommonPopupUI(ChatCommon.GuildDeleteConfirmDialog, Params, self)
end

function M:_SetStar(bStar)
  local StarVisibility = bStar and "SelfHitTestInvisible" or "Collapsed"
  self.Image_Star:SetVisibility(UIConst.VisibilityOp[StarVisibility])
  local PlayerNameSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(self.Text_PlayerName)
  local Size = PlayerNameSlot:GetSize()
  Size.X = bStar and self.PlayerNameWithStar or self.PlayerNameWithoutStar
  PlayerNameSlot:SetSize(Size)
end

function M:_SetHeadIcon(HeadIconId)
  local function SetHeadOpacity(bHasHead)
    local Opacity = bHasHead and 1 or self.PlayerHeadEmpty
    
    self.WBP_Com_ItemHead:SetRenderOpacity(Opacity)
  end
  
  if not HeadIconId then
    SetHeadOpacity(false)
    return
  end
  local HeadData = DataMgr.HeadSculpture[HeadIconId]
  SetHeadOpacity(true)
  self.WBP_Com_ItemHead:SetHeadIconById(HeadIconId)
end

function M:_SetEmptyState(bIsEmpty)
  self.WBP_Com_ItemHead:SetHeadIconEmpty(bIsEmpty)
  if bIsEmpty then
    self.Group_Normal:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.Group_Level:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.Group_Empty:SetVisibility(UIConst.VisibilityOp.Visible)
    self.Common_Subsize_Reddot_Num:SetVisibility(UIConst.VisibilityOp.Collapsed)
  else
    self.Group_Normal:SetVisibility(UIConst.VisibilityOp.Visible)
    self.Group_Level:SetVisibility(UIConst.VisibilityOp.Visible)
    self.Group_Empty:SetVisibility(UIConst.VisibilityOp.Collapsed)
    self.Common_Subsize_Reddot_Num:SetVisibility(UIConst.VisibilityOp.Visible)
  end
end

function M:_SetGuildOnlineState(AvatarInfo)
  self.Group_TeamPlayerNum:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Group_OnlineState:SetVisibility(UIConst.VisibilityOp.Visible)
  if AvatarInfo and AvatarInfo.IsOnline then
    self.Text_OnlineState:SetText(GText("UI_Friend_Online"))
    self.Text_OnlineState:SetColorAndOpacity(self.PlayerOnline)
    self.Image_StatePoint:SetColorAndOpacity(self.PlayerOnline.SpecifiedColor)
  else
    self.Text_OnlineState:SetText(GText("UI_Friend_State_Offline"))
    self.Text_OnlineState:SetColorAndOpacity(self.PlayerOffline)
    self.Image_StatePoint:SetColorAndOpacity(self.PlayerOffline.SpecifiedColor)
  end
end

function M:_SetOnlineState(AvatarInfo)
  self.Group_TeamPlayerNum:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Group_OnlineState:SetVisibility(UIConst.VisibilityOp.Visible)
  if not AvatarInfo.IsOnline then
    self.Text_OnlineState:SetText(GText("UI_Friend_State_Offline"))
    self.Text_OnlineState:SetColorAndOpacity(self.PlayerOffline)
    self.Image_StatePoint:SetColorAndOpacity(self.PlayerOffline.SpecifiedColor)
  elseif not AvatarInfo.IsInDungeon and not AvatarInfo.IsInSpecialQuest then
    self.Text_OnlineState:SetText(GText("UI_Friend_Online"))
    self.Text_OnlineState:SetColorAndOpacity(self.PlayerOnline)
    self.Image_StatePoint:SetColorAndOpacity(self.PlayerOnline.SpecifiedColor)
  else
    self.Text_OnlineState:SetText(GText("UI_Chat_InDungeon"))
    self.Text_OnlineState:SetColorAndOpacity(self.PlayerBusy)
    self.Image_StatePoint:SetColorAndOpacity(self.PlayerBusy.SpecifiedColor)
  end
end

function M:_SetTeamIndexInfo(AvatarInfo, Index)
  self.Group_OnlineState:SetVisibility(UIConst.VisibilityOp.Collapsed)
  self.Group_TeamPlayerNum:SetVisibility(UIConst.VisibilityOp.Visible)
  local TeamModel = TeamController:GetModel()
  if nil == Index then
    local MainPlayer = GWorld:GetMainPlayer()
    local Member = TeamModel:GetTeamMember(MainPlayer.Eid)
    Index = Member.Index
  end
  self.TeamPlayer_Tag:Init(TeamModel:IsTeamLeader(AvatarInfo.Uid), Index, AvatarInfo.Uid)
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  local IsEventHandled = false
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    IsEventHandled = self:OnGamePadDown(InKeyName)
  end
  if IsEventHandled then
    return UWidgetBlueprintLibrary.Handled()
  end
  return UWidgetBlueprintLibrary.UnHandled()
end

function M:OnGamePadDown(InKeyName)
  local IsEventHandled = false
  if InKeyName == Const.GamepadFaceButtonRight then
    if self.IsOpen then
      IsEventHandled = true
      self.WBP_Com_ItemHead:BtnAreaOnUnhovered()
      self.WBP_Com_ItemHead:PlayNormal()
      self:SetFocus()
    end
  elseif InKeyName == Const.GamepadFaceButtonDown and not self.IsOpen and self._bSetUpEvent then
    self:OpenPlayerHeadMenu()
    self.WBP_Com_ItemHead:BtnAreaOnHovered()
    IsEventHandled = true
  end
  return IsEventHandled
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  self.IsEnter = true
  if UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad or self:IsAnimationPlaying(self.In) then
    return UIUtils.Handle
  end
  self:Select()
  return UIUtils.Handle
end

function M:OnAnimationFinished(InAnimation)
  if InAnimation == self.In and UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad and self.IsEnter then
    self:Select()
  end
end

function M:OnHeadMenuOpenChanged(bOpen)
  self.IsOpen = bOpen
  self.Owner:UpdateUIStyleInPlatform()
  if bOpen or UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad then
    return
  end
  self:SetFocus()
end

AssembleComponents(M)
return M
