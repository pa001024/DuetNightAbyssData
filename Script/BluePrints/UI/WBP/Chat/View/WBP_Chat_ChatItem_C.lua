require("UnLua")
local ChatCommon = require("BluePrints.UI.WBP.Chat.ChatCommon")
local FriendController = require("BluePrints.UI.WBP.Friend.FriendController")
local TimeUtils = require("Utils.TimeUtils")
local ChatController = require("BluePrints.UI.WBP.Chat.ChatController")
local ChatModel = ChatController:GetModel()
local AutoChessShareModel = require("BluePrints.UI.AutoChess.AutoChessShareModel")
local ChatFocusType = ChatCommon.ChatFocusType
local UIUtils = require("Utils.UIUtils")
local M = Class({
  "BluePrints.Common.TimerMgr",
  "BluePrints.UI.BP_EMUserWidget_C"
})
M._components = {
  "BluePrints.UI.WBP.Chat.View.HeadAnchorComp"
}

function M:Construct()
  self.Text_NewMessage:SetText(GText("UI_Chat_NewMsgLine"))
  self.Head_AnchorLeft.OnGetMenuContentEvent:Bind(self, self.OnAnchorGetUserMenuContent)
  self.Head_AnchorLeft.OnMenuOpenChanged:Add(self, self.HeadMenuOpenChanged)
  self.Head_AnchorRight.OnGetMenuContentEvent:Bind(self, self.OnAnchorGetUserMenuContent)
  self.Head_AnchorRight.OnMenuOpenChanged:Add(self, self.HeadMenuOpenChanged)
  GuildController:RegisterEvent(self, function(self, EventId, ...)
    local Info = (...)
    if EventId == GuildCommon.EventID.OnGetGuildInfo and Info and self.WaitGuildId == Info.GuildId then
      self:OnGetGuildFullInfo(Info)
    end
  end)
end

function M:Destruct()
  self:_CancelCardGuildInfoRequest()
  self.Head_AnchorLeft.OnGetMenuContentEvent:Unbind()
  self.Head_AnchorLeft.OnMenuOpenChanged:Remove(self, self.HeadMenuOpenChanged)
  self.Head_AnchorRight.OnGetMenuContentEvent:Unbind()
  self.Head_AnchorRight.OnMenuOpenChanged:Remove(self, self.HeadMenuOpenChanged)
  self:CleanUpAnchor()
  GuildController:UnRegisterEvent(self)
end

function M:BP_OnEntryReleased()
  self:_CancelCardGuildInfoRequest()
  self.Text_LeftDialog:SetText("")
  self.Text_LeftDialog:SetText("")
  self:_ResetTeamInfoCards()
  self.Content.UI = nil
end

function M:_ResetTeamInfoCards()
  if self.TeamInfo_L and self.TeamInfo_L.Reset then
    self.TeamInfo_L:Reset()
  end
  if self.TeamInfo_R and self.TeamInfo_R.Reset then
    self.TeamInfo_R:Reset()
  end
  self.TeamInfo = nil
end

function M:OnListItemObjectSet(Content)
  self:_CancelCardGuildInfoRequest()
  self:_ResetTeamInfoCards()
  Content.UI = self
  self.Content = Content
  self.MsgWrap = Content.Data
  self.Owner = Content.Owner
  self.SelectMask = nil
  self.Group_Switcher:SetActiveWidgetIndex(self.MsgWrap.MsgType)
  local Switch = {
    [ChatCommon.MsgType.Other] = self.OnListItemObjectSet_Other,
    [ChatCommon.MsgType.System] = self.OnListItemObjectSet_System,
    [ChatCommon.MsgType.Self] = self.OnListItemObjectSet_Self,
    [ChatCommon.MsgType.Time] = self.OnListItemObjectSet_Time
  }
  if Switch[self.MsgWrap.MsgType] then
    Switch[self.MsgWrap.MsgType](self, Content)
  end
  if CommonUtils.GetDeviceTypeByPlatformName(self) ~= "Mobile" then
    self:SetNavigationRuleCustom(UE4.EUINavigation.Up, {
      self,
      self.OnNavigateUp
    })
    self:SetNavigationRuleCustom(UE4.EUINavigation.Down, {
      self,
      self.OnNavigateDown
    })
  end
end

function M:OnListItemObjectSet_Other(Content)
  self.HeadAnchor = self.Head_AnchorLeft
  self.Head = self.HeadLeft
  self.NameTitleGroup = self.HB_Left
  self.HeadGroup = self.Group_HeadLeft
  self.HeadAnchor:SetPlacement(EMenuPlacement.MenuPlacement_MenuRight)
  self.TextPlayerName = self.Text_LeftPlayerName
  self.TextDialog = self.Text_LeftDialog
  self.TextDialogFontSize = self.TextDialog:BP_GetCurrentDefaultTextStyle().Font.Size
  self.NumLevel = self.Num_LevelLeft
  self.GroupFace = self.Group_FaceLeft
  self.ImageFace = self.Image_FaceLeft
  self.ImageBg = self.Image_LeftDialogBG
  self.Switcher = self.WidgetSwitcher_Bubble_L
  self.ModPlan = self.Bubble_ModPlan_L
  self.AppearancePlanBubble = self.AppearancePlanBubble_L
  self.AutoChessShareBubble = self.AutoChessShare_L
  self.GiftItem = self.Chat_GiftItemLeft
  self.ChatCardCoop = self.ChatCardCoop_L
  self.TitleWidget = self.TitleLeft
  self.GuildInvite = self.GuildInvite_L
  self.TeamInfo = self.TeamInfo_L
  self:InitSelectMask(self.Image_LeftControllerLight)
  self:_SetUpChatContent(self.MsgWrap)
end

function M:OnListItemObjectSet_System(Content)
  local Text = Content.Text
  if nil == Text and nil ~= self.MsgWrap.Message then
    Text = self.MsgWrap.Message.Content
  end
  self.Text_Tips:SetText(Text)
end

function M:OnListItemObjectSet_Self(Content)
  self.HeadAnchor = self.Head_AnchorRight
  self.Head = self.HeadRight
  self.NameTitleGroup = self.HB_Right
  self.HeadGroup = self.Group_HeadRight
  self.HeadAnchor:SetPlacement(EMenuPlacement.MenuPlacement_MenuLeft)
  self.TextPlayerName = self.Text_RightPlayerName
  self.TextDialog = self.Text_RightDialog
  self.TextDialogFontSize = self.TextDialog:BP_GetCurrentDefaultTextStyle().Font.Size
  self.NumLevel = self.Num_LevelRight
  self.GroupFace = self.Group_FaceRight
  self.ImageFace = self.Image_FaceRight
  self.ImageBg = self.Image_RightDialogBG
  self.Switcher = self.WidgetSwitcher_Bubble_R
  self.ModPlan = self.Bubble_ModPlan_R
  self.AppearancePlanBubble = self.AppearancePlanBubble_R
  self.AutoChessShareBubble = self.AutoChessShare_R
  self.GiftItem = self.Chat_GiftItemRight
  self.ChatCardCoop = self.ChatCardCoop_R
  self.TitleWidget = self.TitleRight
  self.GuildInvite = self.GuildInvite_R
  self.TeamInfo = self.TeamInfo_R
  self:InitSelectMask(self.Image_RightControllerLight)
  self:_SetUpChatContent(self.MsgWrap)
end

function M:OnListItemObjectSet_Time(Content)
  local Time = math.floor(self.MsgWrap.Message.Time + 0.5)
  local NowTime = TimeUtils.NowTime()
  local Year, Month, Day = TimeUtils.TimestampToData(NowTime)
  local TodayTime = TimeUtils.DataToTimestamp(Year, Month, Day, 0, 0, 0)
  local TimeDiff = Time - TodayTime
  local DateText = ""
  if TimeDiff < 0 and TimeDiff >= -CommonConst.SECOND_IN_DAY then
    DateText = GText("UI_Chat_Yesterday") .. "  "
  elseif TimeDiff < -CommonConst.SECOND_IN_DAY then
    DateText = GDate_YMD_Timestamp(Time) .. "  "
  end
  local ClockText = table.concat(string.split(TimeUtils.TimeToHMSStr(Time), ":"), ":", 1, 2)
  self.Text_MessageTime:SetText(DateText .. ClockText)
end

function M:_UpdateHeadClickableState()
  local isSelf = self.MsgWrap.MsgType == ChatCommon.MsgType.Self
  local isDungeonOrSettlement = not GWorld:GetAvatar():IsInDungeon() and GWorld.GameInstance.IsInTempScene and GWorld.GameInstance:IsInTempScene()
  local shouldBeHittestInvisible = isSelf and isDungeonOrSettlement
  if shouldBeHittestInvisible then
    self.Head:SetVisibility(UIConst.VisibilityOp.HitTestInvisible)
  else
    self.Head:SetVisibility(UIConst.VisibilityOp.Visible)
  end
end

function M:_SetUpChatContent(MsgWrap)
  local Message = MsgWrap.Message
  local AvatarInfo = Message.Sender
  local MessageContent = Message
  if Message.Sender.Uid == ChatController:GetAvatar().Uid then
    AvatarInfo = ChatController:GetAvatar()
  elseif ChatModel:GetCurrentFriendUid() and ChatModel:GetCurrentChannel() == ChatCommon.ChannelDef.Friend then
    local FriendData = FriendController:GetModel():GetFriendDict()[ChatModel:GetCurrentFriendUid()]
    if FriendData and FriendData.Info then
      AvatarInfo = FriendData.Info
    end
  end
  self.Head:SetHoldUp(true)
  self.Head:BindOnClickEvent(function()
    self:GetCardGuildInfo(AvatarInfo.GuildId, AvatarInfo.Uid)
  end)
  self.CardGuildInfoParams = {
    GuildId = AvatarInfo.GuildId,
    Uid = AvatarInfo.Uid
  }
  self:SetupAnchor(self.HeadAnchor, self.Head, AvatarInfo, false, MessageContent)
  local HeadIconId = AvatarInfo.HeadIconId
  if nil == HeadIconId or 0 == HeadIconId then
    HeadIconId = 10001
  end
  self.Head:SetHeadIconById(HeadIconId)
  self.Head:SetHeadFrame(AvatarInfo.HeadFrameId)
  self.TextPlayerName:SetText(AvatarInfo.Nickname)
  self.NumLevel:SetText(AvatarInfo.Level)
  if self.TitleWidget then
    UIUtils.SetTitle(self.TitleWidget, AvatarInfo)
  end
  self:_ParseEmoji(MsgWrap)
  self:_ParseModSuitInfo(MsgWrap)
  self:_ParseAsyncCombatShareInfo(MsgWrap)
  self:_ParseGuildInviteInfo(MsgWrap)
  self:_ParseTeamInfo(MsgWrap)
  self:_UpdateHeadClickableState()
end

function M:_ShowNormalContent(Content)
  self.ImageBg:SetVisibility(UIConst.VisibilityOp.SelfHitTestInvisible)
  self.TextDialog:SetVisibility(UIConst.VisibilityOp.Visible)
  self.TextDialog:SetText(Content)
  self.TextDialog:SetWrapTextAt(self.Owner:CalcWrapTextAt())
end

function M:_ParseGuildInviteInfo(MsgWrap)
  local GuildRecruitInfo = MsgWrap.GuildRecruitInfo
  if GuildRecruitInfo then
    local isFromOther = self.Switcher == self.WidgetSwitcher_Bubble_L
    self.Switcher:SetActiveWidgetIndex(3)
    self.GuildInvite:InitGuildInviteItem(GuildRecruitInfo, isFromOther)
  end
end

function M:_SetBubbleWidget(Widget, FallbackIndex)
  if Widget and self.Switcher and self.Switcher.SetActiveWidget then
    self.Switcher:SetActiveWidget(Widget)
  elseif nil ~= FallbackIndex then
    self.Switcher:SetActiveWidgetIndex(FallbackIndex)
  end
end

function M:_ParseEmoji(MsgWrap)
  local Content = MsgWrap.Message.Content
  local EmojiInfos = MsgWrap.EmojiInfos
  self.GroupFace:SetVisibility(UIConst.VisibilityOp.Collapsed)
  if table.isempty(EmojiInfos) then
    self:_ShowNormalContent(Content)
    return
  end
  for _, EmojiInfo in ipairs(EmojiInfos) do
    if not EmojiInfo.bSticker then
      local EmojiInfoPartten = "%[" .. EmojiInfo.Id .. "%]"
      local EmojiHeight = math.floor(self.TextDialogFontSize * 2 * (self.EmojiHeight / 1.5) + 0.5)
      local EmojiWidth = EmojiHeight
      local Deco = self.TextDialog.InstanceDecorators:GetRef(1)
      if not IsValid(Deco) then
        Utils.Traceback(ErrorTag, "鎵捐摑鍥剧湅鐪嬶紝鑱婂ぉ姘旀场鏂囨湰妗嗙殑瀵屾枃鏈楗板櫒涓㈠け")
        return
      end
      local TableRow = FRichImageRow()
      local Res = UDataTableFunctionLibrary.GetDataTableRowFromName(Deco.ImageSet, EmojiInfo.Id, TableRow)
      if not Res then
        Utils.Traceback(ErrorTag, "鎵剧瓥鍒掔湅鐪嬶紝琛ㄦ儏鍖呭瘜鏂囨湰鐨凞ataTable鎵句笉鍒拌繖涓狵ey :" .. EmojiInfo.Id)
        return
      end
      local Img = TableRow.Brush.ResourceObject
      if not IsValid(Img) then
        Utils.Traceback(ErrorTag, "鎵剧瓥鍒掔湅鐪嬶紝琛ㄦ儏鍖呭瘜鏂囨湰鐨凞ataTable娌℃湁閰嶇疆琛ㄦ儏璐村浘锛孠ey :" .. EmojiInfo.Id)
        return
      end
      local Scale = Img:Blueprint_GetSizeX() / Img:Blueprint_GetSizeY()
      EmojiWidth = math.floor(EmojiHeight * Scale + 0.5)
      local EmojiRichPartten = string.format("<Img id=\"%s\" height=\"%s\" width=\"%s\" stretch=\"ScaleToFill\"></>", EmojiInfo.Id, EmojiHeight, EmojiWidth)
      Content = string.gsub(Content, EmojiInfoPartten, EmojiRichPartten)
    else
      self.GroupFace:SetVisibility(UIConst.VisibilityOp.Visible)
      self.ImageBg:SetVisibility(UIConst.VisibilityOp.Collapsed)
      self.TextDialog:SetVisibility(UIConst.VisibilityOp.Collapsed)
      local IconPath = DataMgr.ChatEmoji[EmojiInfo.GroupId][EmojiInfo.Id].Icon
      local Img = IconPath and LoadObject(IconPath) or nil
      if IsValid(Img) then
        self.ImageFace:SetBrushResourceObject(Img)
      end
      return
    end
  end
  self:_ShowNormalContent(Content)
end

function M:_ParseModSuitInfo(MsgWrap)
  self:_SetBubbleWidget(self.TextDialog:GetParent(), 0)
  local ModSuitInfo = MsgWrap.ModSuitInfo
  local DyePlanInfo = MsgWrap.DyePlanInfo
  local GiftInfo = MsgWrap.GiftInfo
  local AppearancePlanInfo = MsgWrap.AppearancePlanInfo
  if ModSuitInfo then
    self:_SetBubbleWidget(self.ModPlan, 1)
    local bSelfMsg = self.MsgWrap.MsgType == ChatCommon.MsgType.Self
    self.ModPlan:InitMod(ModSuitInfo, bSelfMsg, MsgWrap.Message.Sender.Nickname)
  elseif DyePlanInfo then
    self:_SetBubbleWidget(self.ModPlan, 1)
    local bSelfMsg = self.MsgWrap.MsgType == ChatCommon.MsgType.Self
    self.ModPlan:InitDye(DyePlanInfo, bSelfMsg)
  elseif AppearancePlanInfo then
    local bSelfMsg = self.MsgWrap.MsgType == ChatCommon.MsgType.Self
    if self.AppearancePlanBubble and self.AppearancePlanBubble.InitAppearancePlan then
      self:_SetBubbleWidget(self.AppearancePlanBubble, 0)
      self.AppearancePlanBubble:InitAppearancePlan(AppearancePlanInfo, bSelfMsg, MsgWrap.Message.Sender.Nickname)
    else
      self:_SetBubbleWidget(self.TextDialog:GetParent(), 0)
      self:_ShowNormalContent(ChatController:ParseAppearancePlanText(MsgWrap) or MsgWrap.Message.Content)
    end
  elseif GiftInfo then
    self:_SetBubbleWidget(self.GiftItem, 2)
    local bSelfMsg = self.MsgWrap.MsgType == ChatCommon.MsgType.Self
    self.GiftItem:InitChatGiftItem(GiftInfo, bSelfMsg)
  elseif MsgWrap.AutoChessShareInfo then
    local bSelfMsg = self.MsgWrap.MsgType == ChatCommon.MsgType.Self
    if self.AutoChessShareBubble and self.AutoChessShareBubble.InitAutoChessShare then
      self:_SetBubbleWidget(self.AutoChessShareBubble, 0)
      self.AutoChessShareBubble:InitAutoChessShare(MsgWrap.AutoChessShareInfo, bSelfMsg, MsgWrap.Message.Sender.Nickname)
    else
      self:_SetBubbleWidget(self.TextDialog:GetParent(), 0)
      self:_ShowNormalContent(ChatController:ParseAutoChessShareText(MsgWrap) or MsgWrap.Message.Content)
    end
  end
end

function M:_ParseAsyncCombatShareInfo(MsgWrap)
  local AsyncCombatRoomInfo = MsgWrap.AsyncCombatRoomInfo
  if AsyncCombatRoomInfo then
    self:_SetBubbleWidget(self.ChatCardCoop, 4)
    local bSelfMsg = self.MsgWrap.MsgType == ChatCommon.MsgType.Self
    self.ChatCardCoop:InitCoopChatCard(AsyncCombatRoomInfo, bSelfMsg)
  end
end

function M:_ParseTeamInfo(MsgWrap)
  local TeamInfo = MsgWrap.TeamInfo
  if TeamInfo and self.TeamInfo and self.TeamInfo.InitTeamInfo then
    local bSelfMsg = MsgWrap.MsgType == ChatCommon.MsgType.Self
    if self.TeamInfo:InitTeamInfo(TeamInfo, bSelfMsg) then
      self:_SetBubbleWidget(self.TeamInfo, 0)
      return
    end
  end
  if TeamInfo or MsgWrap.bInvalidTeamInfo then
    self:_SetBubbleWidget(self.TextDialog:GetParent(), 0)
    self:_ShowNormalContent(ChatController:ParseTeamInfoText(MsgWrap) or GText("UI_RecruitMembers"))
  end
end

function M:InitSelectMask(Widget)
  self.SelectMask = Widget
  if self.Owner.OnInitSelectMask then
    self.Owner:OnInitSelectMask()
  end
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

function M:IsShowCheckPlan(InKeyName)
  local MsgWrap = self.MsgWrap
  if not MsgWrap then
    return false
  end
  local bOtherTeamInfo = MsgWrap.TeamInfo and MsgWrap.MsgType == ChatCommon.MsgType.Other
  return MsgWrap.ModSuitInfo or MsgWrap.DyePlanInfo or MsgWrap.AppearancePlanInfo or MsgWrap.GuildRecruitInfo or MsgWrap.AsyncCombatRoomInfo or MsgWrap.AutoChessShareInfo or bOtherTeamInfo
end

function M:OnCheckPlanGamePadDown()
  local IsEventHandled = false
  if self.IsOpen or self.Owner.FocusStateType ~= ChatFocusType.SelectChat then
    return IsEventHandled
  end
  if self.MsgWrap.ModSuitInfo then
    if self.ModPlan and self.ModPlan.OnBtnClickInMod then
      self.ModPlan:OnBtnClickInMod()
    end
    IsEventHandled = true
  elseif self.MsgWrap.DyePlanInfo then
    if self.ModPlan and self.ModPlan.OnBtnClickInSkin then
      self.ModPlan:OnBtnClickInSkin()
    end
    IsEventHandled = true
  elseif self.MsgWrap.AppearancePlanInfo then
    if self.AppearancePlanBubble and self.AppearancePlanBubble.OnBtnClick then
      self.AppearancePlanBubble:OnBtnClick()
    end
    IsEventHandled = true
  elseif self.MsgWrap.GuildRecruitInfo then
    if self.GuildInvite and self.GuildInvite.OnClickBtnOpenGuildDetail then
      self.GuildInvite:OnClickBtnOpenGuildDetail()
    end
    IsEventHandled = true
  elseif self.MsgWrap.AsyncCombatRoomInfo then
    if self.ChatCardCoop and self.ChatCardCoop.OnClicked then
      self.ChatCardCoop:OnClicked()
    end
    IsEventHandled = true
  elseif self.MsgWrap.AutoChessShareInfo then
    if self.AutoChessShareBubble and self.AutoChessShareBubble.OnBtnClick then
      self.AutoChessShareBubble:OnBtnClick()
    end
    IsEventHandled = true
  elseif self.MsgWrap.TeamInfo and self.MsgWrap.MsgType == ChatCommon.MsgType.Other then
    if self.TeamInfo and self.TeamInfo.OnClicked then
      self.TeamInfo:OnClicked()
    end
    IsEventHandled = true
  end
  return IsEventHandled
end

function M:OnGamePadDown(InKeyName)
  local IsEventHandled = false
  if InKeyName == Const.GamepadFaceButtonRight then
    if self.IsOpen then
      IsEventHandled = true
      self.Head:BtnAreaOnUnhovered()
      self.Head:PlayNormal()
      self:SetFocus()
    end
  elseif InKeyName == Const.GamepadFaceButtonDown then
    if not self.IsOpen and self.Owner.FocusStateType == ChatFocusType.SelectChat then
      local SourceItem = self
      if SourceItem then
        SourceItem.MenuInvoker = SourceItem ~= self and self or nil
        SourceItem:GetCardGuildInfo(SourceItem.CardGuildInfoParams.GuildId, SourceItem.CardGuildInfoParams.Uid)
        SourceItem.Head:BtnAreaOnHovered()
        IsEventHandled = true
      end
    end
  elseif InKeyName == Const.GamepadFaceButtonLeft then
    IsEventHandled = self:OnCheckPlanGamePadDown()
  elseif InKeyName == Const.GamepadFaceButtonUp and not self.IsOpen and self.Owner.FocusStateType == ChatFocusType.SelectChat and self.MsgWrap.GuildRecruitInfo then
    self.GuildInvite:OnClickBtnGuild()
    IsEventHandled = true
  end
  return IsEventHandled
end

function M:SelectMessage(IsSelect)
  if not self.SelectMask or IsSelect and self.Owner.FocusStateType ~= ChatFocusType.SelectChat then
    return
  end
  local Visibility = IsSelect and UIConst.VisibilityOp.Visible or UIConst.VisibilityOp.Collapsed
  self.SelectMask:SetVisibility(Visibility)
  self.GuildInvite.Key_Controller:SetVisibility(Visibility)
  self.GuildInvite.Key_Name:SetVisibility(Visibility)
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  self.IsEnter = true
  self.Owner.CurrSelectChatItem = self
  if self.Owner.FocusStateType == ChatFocusType.SelectChat then
    self.Owner:UpdateUIStyleInPlatform()
  end
  if UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad or self:IsAnimationPlaying(self.In) then
    return UIUtils.Handle
  end
  self:SelectMessage(true)
  return UIUtils.Handle
end

function M:OnFocusLost(InFocusEvent)
  self.IsEnter = false
  if UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad or self:IsAnimationPlaying(self.In) then
    return
  end
  self:SelectMessage(false)
end

function M:OnHeadMenuOpenChanged(bOpen)
  self.IsOpen = bOpen
  self.Owner:UpdateUIStyleInPlatform()
  if bOpen or UIUtils.UtilsGetCurrentInputType() ~= ECommonInputType.Gamepad then
    return
  end
  local FocusTarget = self.MenuInvoker
  self.MenuInvoker = nil
  if FocusTarget and IsValid(FocusTarget) then
    FocusTarget:SetFocus()
    return
  end
  self:SetFocus()
end

function M:OnNavigateUp()
  local Index = self.Content.Index
  local FocusStateType = self.Owner.FocusStateType
  for i = Index - 1, 1, -1 do
    local Content = self.Owner.List_Dialog:GetListItems():Get(i)
    local Widget = Content.UI
    if IsValid(Widget) then
      if Widget.SelectMask or FocusStateType ~= ChatFocusType.SelectChat then
        return Widget
      end
    else
      break
    end
  end
  if Index > 1 then
    for i = Index - 2, 1, -1 do
      local Content = self.Owner.List_Dialog:GetItemAt(i)
      local MsgType = Content.Data.MsgType
      if MsgType == ChatCommon.MsgType.Self or MsgType == ChatCommon.MsgType.Other then
        self.Owner.List_Dialog:NavigateToIndex(i)
        break
      end
    end
  end
  return self
end

function M:OnNavigateDown()
  local Index = self.Content.Index
  local FocusStateType = self.Owner.FocusStateType
  local ItemLists = self.Owner.List_Dialog:GetListItems()
  for i = Index + 1, ItemLists:Num() do
    local Content = ItemLists:Get(i)
    local Widget = Content.UI
    if IsValid(Widget) then
      if Widget.SelectMask or FocusStateType ~= ChatFocusType.SelectChat then
        return Widget
      end
    else
      break
    end
  end
  if Index < ItemLists:Num() then
    for i = Index, ItemLists:Num() - 1 do
      local Content = self.Owner.List_Dialog:GetItemAt(i)
      local MsgType = Content.Data.MsgType
      if MsgType == ChatCommon.MsgType.Self or MsgType == ChatCommon.MsgType.Other then
        self.Owner.List_Dialog:NavigateToIndex(i)
        break
      end
    end
  end
  return self
end

function M:_CancelCardGuildInfoRequest()
  self._CardGuildRequestId = (self._CardGuildRequestId or 0) + 1
  self._CardGuildRequestUid = nil
  self._CardGuildRequestContent = nil
  self._CardGuildRequestMsgWrap = nil
  self._CardGuildRequestAnchor = nil
  self._CardGuildRequestAvatar = nil
  self.WaitCardGuildInfo = nil
  self.WaitGuildId = nil
  self.CardGuildFullInfo = nil
  self.CardGuildChatOpen = nil
end

function M:_IsCardGuildInfoRequestCurrent(RequestId)
  if not IsValid(self) then
    return false
  end
  local Info = self._AvatarInfo
  return self.WaitCardGuildInfo ~= nil and self._CardGuildRequestId == RequestId and self.Content == self._CardGuildRequestContent and self.MsgWrap == self._CardGuildRequestMsgWrap and self.HeadAnchor == self._CardGuildRequestAnchor and Info and tonumber(Info.Uid or Info.Uuid) == self._CardGuildRequestUid and ChatController:GetAvatar() == self._CardGuildRequestAvatar
end

function M:WaitCardGuildInfoCallback()
  if not self.WaitCardGuildInfo then
    return
  end
  self.WaitCardGuildInfo = self.WaitCardGuildInfo - 1
  if 0 == self.WaitCardGuildInfo then
    local MenuGuildInfo
    if self.CardGuildFullInfo then
      MenuGuildInfo = {}
      for Key, Value in pairs(self.CardGuildFullInfo) do
        MenuGuildInfo[Key] = Value
      end
      setmetatable(MenuGuildInfo, getmetatable(self.CardGuildFullInfo))
      MenuGuildInfo.CardGuildChatOpen = self.CardGuildChatOpen
    end
    local Anchor = self.HeadAnchor
    self:_CancelCardGuildInfoRequest()
    self:SetGuildFullInfo(MenuGuildInfo, true)
    Anchor:Open(true)
  end
end

function M:GetCardGuildInfo(GuildId, Uid)
  local Avatar = ChatController:GetAvatar()
  local TargetUid = tonumber(Uid)
  if not (Avatar and self.HeadAnchor and TargetUid) or TargetUid <= 0 then
    return
  end
  self:_CancelCardGuildInfoRequest()
  local RequestId = self._CardGuildRequestId
  self._CardGuildRequestUid = TargetUid
  self._CardGuildRequestContent = self.Content
  self._CardGuildRequestMsgWrap = self.MsgWrap
  self._CardGuildRequestAnchor = self.HeadAnchor
  self._CardGuildRequestAvatar = Avatar
  self._CardGuildMemberReady = false
  self._CardGuildInfoReady = false
  self._CardGuildChatReady = false
  self.WaitCardGuildInfo = 2
  Avatar:QueryGuildMemberInfo(function(Ret, MemberInfos)
    if not (IsValid(self) and self:_IsCardGuildInfoRequestCurrent(RequestId)) or self._CardGuildMemberReady then
      return
    end
    if Ret ~= ErrorCode.RET_SUCCESS then
      self:_CancelCardGuildInfoRequest()
      return
    end
    self._CardGuildMemberReady = true
    local Info = type(MemberInfos) == "table" and (MemberInfos[TargetUid] or MemberInfos[tostring(TargetUid)])
    local CurrentGuildId = type(Info) == "table" and tonumber(Info.GuildId)
    if not CurrentGuildId or CurrentGuildId < 0 then
      self:_CancelCardGuildInfoRequest()
      return
    end
    if CurrentGuildId > 0 then
      local CurrGuild = GuildController:GetModel():GetCurrGuild()
      if CurrentGuildId == tonumber(Avatar.GuildId) and CurrGuild and tonumber(CurrGuild.GuildId) == CurrentGuildId then
        self:OnGetGuildFullInfo(CurrGuild)
      else
        self.WaitGuildId = CurrentGuildId
        GuildController:SendGetGuildInfo(CurrentGuildId)
      end
      Avatar:QueryGuildChatOpen(function(ChatRet, IsOpen)
        if not (IsValid(self) and self:_IsCardGuildInfoRequestCurrent(RequestId)) or self._CardGuildChatReady then
          return
        end
        if ChatRet ~= ErrorCode.RET_SUCCESS then
          self:_CancelCardGuildInfoRequest()
          return
        end
        self._CardGuildChatReady = true
        self.CardGuildChatOpen = IsOpen
        self:WaitCardGuildInfoCallback()
      end, TargetUid, true)
    else
      local OldInfo = self._AvatarInfo
      local MenuInfo = {}
      for Key, Value in pairs(OldInfo) do
        MenuInfo[Key] = Value
      end
      for Key, Value in pairs(Info) do
        MenuInfo[Key] = Value
      end
      MenuInfo.Uid = TargetUid
      MenuInfo.Nickname = MenuInfo.Nickname or OldInfo.Nickname
      MenuInfo.Level = MenuInfo.Level or OldInfo.Level
      MenuInfo.GuildId, MenuInfo.GuildID = 0, 0
      MenuInfo.GuildSimpleInfo, MenuInfo.GuildName = nil, nil
      MenuInfo.GuildLogoInfo, MenuInfo.GuildLogo = nil, nil
      self._AvatarInfo = MenuInfo
      self:OnGetGuildFullInfo(nil)
      self._CardGuildChatReady = true
      self:WaitCardGuildInfoCallback()
    end
  end, {TargetUid}, true)
end

function M:OnGetGuildFullInfo(Info)
  if not self:_IsCardGuildInfoRequestCurrent(self._CardGuildRequestId) or self._CardGuildInfoReady then
    return
  end
  self._CardGuildInfoReady = true
  self.WaitGuildId = nil
  self.CardGuildFullInfo = Info
  self:WaitCardGuildInfoCallback()
end

AssembleComponents(M)
return M
