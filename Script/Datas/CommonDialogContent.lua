local LocalTimeProxy = (DataMgr or {}).LocalTimeProxy or function(x)
  return x
end
local ReadOnly = (DataMgr or {}).ReadOnly or function(n, x)
  return x
end
return ReadOnly("CommonDialogContent", {
  catching_pets_Probability_statement = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Pet_Capture/Widget/WBP_Pet_Capture_Dialog.WBP_Pet_Capture_Dialog'",
    ContentId = " catching_pets_Probability_statement"
  },
  Abyss_DialogReview = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Abyss/Widget/Dialog_Review/WBP_Abyss_DialogReview.WBP_Abyss_DialogReview'",
    ContentId = "Abyss_DialogReview"
  },
  Abyss_DialogReviewTeam = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Abyss/Widget/Dialog_Review/WBP_Abyss_DialogReviewTeam.WBP_Abyss_DialogReviewTeam'",
    ContentId = "Abyss_DialogReviewTeam"
  },
  ActionPoint_Dialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/ActionPoint/WBP_AP_Dialog.WBP_AP_Dialog'",
    ContentId = "ActionPoint_Dialog"
  },
  Activity_RewardPreview_1 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/RewardPreview/WBP_Activity_RewardPreview.WBP_Activity_RewardPreview'",
    ContentId = "Activity_RewardPreview_1"
  },
  Angling_Dayandnight = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Angling/Widget/WBP_Angling_DayAndNightDialog.WBP_Angling_DayAndNightDialog'",
    ContentId = "Angling_Dayandnight"
  },
  Angling_Rod = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Angling/Widget/WBP_Angling_Dialog.WBP_Angling_Dialog'",
    ContentId = "Angling_Rod"
  },
  Announcement = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Announcement/Widget/WBP_Announcement_MainContent.WBP_Announcement_MainContent'",
    ContentId = "Announcement"
  },
  Announcement_1 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Announcement.WBP_Com_Dialog_Announcement'",
    ContentId = "Announcement_1"
  },
  BattlePassLevelPurchase = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/BattlePass/Widget/WBP_BattlePass_PurchaseDialog.WBP_BattlePass_PurchaseDialog'",
    ContentId = "BattlePassLevelPurchase"
  },
  ChangeKey = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_ChangeKey.WBP_Com_Dialog_ChangeKey'",
    ContentId = "ChangeKey"
  },
  Chat_DontDisturbContent = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Chat/Widget/DontDisturb/WBP_Chat_DontDisturbContent.WBP_Chat_DontDisturbContent'",
    ContentId = "Chat_DontDisturbContent"
  },
  Chat_QuickAnswerEdit_1 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Chat/Widget/QuickAnswer/WBP_Chat_QuickAnswerEdit.WBP_Chat_QuickAnswerEdit'",
    ContentId = "Chat_QuickAnswerEdit_1"
  },
  Chat_Report_1 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Chat/Widget/Report/WBP_Chat_Report.WBP_Chat_Report'",
    ContentId = "Chat_Report_1"
  },
  CombatData_List = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_CombatData.WBP_Com_Dialog_CombatData'",
    ContentId = "CombatData_List"
  },
  Common_Dialog_Attr_2 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Attr02.WBP_Com_Dialog_Attr02'",
    ContentId = "Common_Dialog_Attr_2"
  },
  Common_Reward = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/Reward/WBP_Com_Dialog_Reward02.WBP_Com_Dialog_Reward02'",
    ContentId = "Common_Reward"
  },
  Common_Reward2 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/Reward/WBP_Com_Dialog_Reward01.WBP_Com_Dialog_Reward01'",
    ContentId = "Common_Reward2"
  },
  DailyDetail = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Play/Widget/Daily/Dialog/WBP_Play_DailyDetailDialog.WBP_Play_DailyDetailDialog'",
    ContentId = "DailyDetail"
  },
  DeputeDetail = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Play/Widget/Depute/Dialog/WBP_Play_DeputeDetailDialog.WBP_Play_DeputeDetailDialog'",
    ContentId = "DeputeDetail"
  },
  DialogReview_Tip = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Abyss/Widget/Dialog_Review/WBP_Abyss_DialogReview_Tip.WBP_Abyss_DialogReview_Tip'",
    ContentId = "DialogReview_Tip"
  },
  Dialog_Birth = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Birth.WBP_Com_Dialog_Birth'",
    ContentId = "Dialog_Birth"
  },
  Dialog_Button = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Btn.WBP_Com_Dialog_Btn'",
    ContentId = "Dialog_Button"
  },
  Dialog_Button_CountDown = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Btn_CountDown.WBP_Com_Dialog_Btn_CountDown'",
    ContentId = "Dialog_Button_CountDown"
  },
  Dialog_Button_L = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Btn_L.WBP_Com_Dialog_Btn_L'",
    ContentId = "Dialog_Button_L"
  },
  Dialog_DungeonTicket = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Vote/Widget/WBP_Vote_Dialog_Ticket.WBP_Vote_Dialog_Ticket'",
    ContentId = "Dialog_DungeonTicket"
  },
  Dialog_Input_new = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_InputNew.WBP_Com_Dialog_InputNew'",
    ContentId = "Dialog_Input_new"
  },
  Dialog_Ticket = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Ticket.WBP_Com_Dialog_Ticket'",
    ContentId = "Dialog_Ticket"
  },
  Dialog_Title = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_DialogTitle.WBP_Com_DialogTitle'",
    ContentId = "Dialog_Title"
  },
  Dialog_Title_SubTab = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_DialogTitle_SubTab.WBP_Com_DialogTitle_SubTab'",
    ContentId = "Dialog_Title_SubTab"
  },
  DispatchAbility = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Map/Widget/Dispatch/WBP_Map_DialogAbility.WBP_Map_DialogAbility'",
    ContentId = "DispatchAbility"
  },
  Dispatch_RewardPack = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Map/Widget/Dispatch/WBP_Map_DialogDispatchRewardPack'",
    ContentId = "Dispatch_RewardPack"
  },
  EliteDrop = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Play/Widget/Depute/Dialog/WBP_Play_DeputeEliteDropDialog.WBP_Play_DeputeEliteDropDialog'",
    ContentId = "EliteDrop"
  },
  Forging_Batch = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Forging/Widget/WBP_Forging_DialogBatch.WBP_Forging_DialogBatch'",
    ContentId = "Forging_Batch"
  },
  Forging_Terminate = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Forging/Widget/WBP_Forging_DialogTerminate.WBP_Forging_DialogTerminate'",
    ContentId = "Forging_Terminate"
  },
  Gacha_Com_Tab = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Tab/Widget/WBP_Com_TabSub01.WBP_Com_TabSub01'",
    ContentId = "Gacha_Com_Tab"
  },
  Gacha_DetailContent = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Gacha/Widget/Detail/WBP_Gacha_DetailContent.WBP_Gacha_DetailContent'",
    ContentId = "Gacha_DetailContent"
  },
  Gacha_History = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Gacha/Widget/Detail/WBP_Gacha_DetailHistoryContent.WBP_Gacha_DetailHistoryContent'",
    ContentId = "Gacha_History"
  },
  Gift_NotEnough = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Gift/Widget/WBP_Gift_ShopTarget_PayContent.WBP_Gift_ShopTarget_PayContent'",
    ContentId = "Gift_NotEnough"
  },
  Group_Tab = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Tab.WBP_Com_Dialog_Tab'",
    ContentId = "Group_Tab"
  },
  ItemExchange = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Completion.WBP_Com_Dialog_Completion'",
    ContentId = "ItemExchange"
  },
  ItemSubsize = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_ItemSubsize.WBP_Com_Dialog_ItemSubsize'",
    ContentId = "ItemSubsize"
  },
  ItemSubsize_Levelup = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Subsize.WBP_Com_Dialog_Subsize'",
    ContentId = "ItemSubsize_Levelup"
  },
  Item_Currency = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Item_Currency.WBP_Com_Dialog_Item_Currency'",
    ContentId = "Item_Currency"
  },
  Item_ForgingCostTip = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Forging/Widget/WBP_Forging_DialogCostTip.WBP_Forging_DialogCostTip'",
    ContentId = "Item_ForgingCostTip"
  },
  Item_SelectHint = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Item_SelectHint.WBP_Com_Dialog_Item_SelectHint'",
    ContentId = "Item_SelectHint"
  },
  Item_SelectHint_Double = {
    ContentId = "Item_SelectHint_Double"
  },
  Item_Tip1 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Item_Tip1.WBP_Com_Dialog_Item_Tip1'",
    ContentId = "Item_Tip1"
  },
  Item_Tip2 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Item_Tip2.WBP_Com_Dialog_Item_Tip2'",
    ContentId = "Item_Tip2"
  },
  Item_Tip3 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Item_Tip3.WBP_Com_Dialog_Item_Tip3'",
    ContentId = "Item_Tip3"
  },
  Levelup_Attr = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Attr.WBP_Com_Dialog_Attr'",
    ContentId = "Levelup_Attr"
  },
  Levelup_Star = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Star.WBP_Com_Dialog_Star'",
    ContentId = "Levelup_Star"
  },
  LimitedPrizePool_DetailHistoryContent = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/History/WBP_LimitedPrizePool_DetailHistoryContent.WBP_LimitedPrizePool_DetailHistoryContent'",
    ContentId = "LimitedPrizePool_DetailHistoryContent"
  },
  List_Friend = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Friend/Widget/WBP_Friend_Window_Dialog.WBP_Friend_Window_Dialog'",
    ContentId = "List_Friend"
  },
  Menu_Head = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Menu/Widget/WBP_Menu_Head_Dialog.WBP_Menu_Head_Dialog'",
    ContentId = "Menu_Head"
  },
  Multiple_selection_Button = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Sift.WBP_Com_Dialog_Sift'",
    ContentId = "Multiple_selection_Button"
  },
  RandomBox = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Bag/Widget/WBP_Bag_RandomBoxDialog.WBP_Bag_RandomBoxDialog'",
    ContentId = "RandomBox"
  },
  Ranking_Dialog_Grouping = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Dailog/WBP_Com_Ranking_Dialog_Grouping.WBP_Com_Ranking_Dialog_Grouping'",
    ContentId = "Ranking_Dialog_Grouping"
  },
  Ranking_Dialog_PlayerTeam = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Dailog/WBP_Com_Ranking_Dialog_PlayerTeam.WBP_Com_Ranking_Dialog_PlayerTeam'",
    ContentId = "Ranking_Dialog_PlayerTeam"
  },
  Ranking_RewardPreview_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Ranking/Widget/Dailog/WBP_Com_Ranking_Dialog_RwardPreview.WBP_Com_Ranking_Dialog_RwardPreview'",
    ContentId = "Ranking_RewardPreview_Content"
  },
  RewardPack_Detail = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Map/Widget/Dispatch/WBP_Map_DialogDispatchPackDetail'",
    ContentId = "RewardPack_Detail"
  },
  RewardPreview_icon = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Map/Widget/Dispatch/WBP_Map_DialogDispatchReward.WBP_Map_DialogDispatchReward'",
    ContentId = "RewardPreview_icon"
  },
  Shop_BuyPackagePart = {
    BPPath = "/Game/UI/WBP/Shop/Widget/WBP_Shop_BuyPackagePart.WBP_Shop_BuyPackagePart",
    ContentId = "Shop_BuyPackagePart"
  },
  Shop_BuySinglePart = {
    BPPath = "/Game/UI/WBP/Shop/Widget/WBP_Shop_BuySinglePart.WBP_Shop_BuySinglePart",
    ContentId = "Shop_BuySinglePart"
  },
  Shop_ExchangePart = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/WBP_Shop_ExchangePart.WBP_Shop_ExchangePart'",
    ContentId = "Shop_ExchangePart"
  },
  Short_Text = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Top_Text.WBP_Com_Dialog_Top_Text'",
    ContentId = "Short_Text"
  },
  Text01 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Text01.WBP_Com_Dialog_Text01'",
    ContentId = "Text01"
  },
  Text02 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Text02.WBP_Com_Dialog_Text02'",
    ContentId = "Text02"
  },
  Text02_OneButton = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_One_Button_Text.WBP_Com_Dialog_One_Button_Text'",
    ContentId = "Text02_OneButton"
  },
  Text03_ListView = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Text03.WBP_Com_Dialog_Text03'",
    ContentId = "Text03_ListView"
  },
  Text04_ListView = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Text04.WBP_Com_Dialog_Text04'",
    ContentId = "Text04_ListView"
  },
  Text_Dummy_Status = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Empty.WBP_Com_Dialog_Empty'",
    ContentId = "Text_Dummy_Status"
  },
  Unlock_node_level = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Text01.WBP_Com_Dialog_Text01'",
    ContentId = "Unlock_node_level"
  },
  WBP_Activity_AutoChess_BuffChoose_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/AutoChess/WBP_Activity_AutoChess_BuffChoosePopUp.WBP_Activity_AutoChess_BuffChoosePopUp'",
    ContentId = "WBP_Activity_AutoChess_BuffChoose_Content"
  },
  WBP_Activity_BuffDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/Fort/WBP_Activity_BuffDialog.WBP_Activity_BuffDialog'",
    ContentId = "WBP_Activity_BuffDialog"
  },
  WBP_Activity_Coop_BeMaster = {
    ContentId = "WBP_Activity_Coop_BeMaster"
  },
  WBP_Activity_Coop_ShareChannelPopUp = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/Coop/WBP_Activity_Coop_SharePopUp.WBP_Activity_Coop_SharePopUp'",
    ContentId = "WBP_Activity_Coop_ShareChannelPopUp"
  },
  WBP_Activity_LimitedPrizePool_DetailHistoryContent_Frame = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/LimitedPrizePool/Frame/WBP_Activity_LimitedPrizePool_DetailHistoryContent_Frame.WBP_Activity_LimitedPrizePool_DetailHistoryContent_Frame'",
    ContentId = "WBP_Activity_LimitedPrizePool_DetailHistoryContent_Frame"
  },
  WBP_Activity_MoneyTree_Dialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/MoneyTree/WBP_Activity_MoneyTree_Dialog.WBP_Activity_MoneyTree_Dialog'",
    ContentId = "WBP_Activity_MoneyTree_Dialog"
  },
  WBP_Activity_TotalRecharge_DetailHistoryContent = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/TotalRecharge/WBP_Activity_TotalRecharge_DetailHistoryContent.WBP_Activity_TotalRecharge_DetailHistoryContent'",
    ContentId = "WBP_Activity_TotalRecharge_DetailHistoryContent"
  },
  WBP_Activity_Weapon_DescDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/Weapon/WBP_Activity_Weapon_DescDialog.WBP_Activity_Weapon_DescDialog'",
    ContentId = "WBP_Activity_Weapon_DescDialog"
  },
  WBP_Activity_Weapon_RefreshPopUp_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/Weapon/WBP_Activity_Weapon_RefreshPopUp.WBP_Activity_Weapon_RefreshPopUp'",
    ContentId = "WBP_Activity_Weapon_RefreshPopUp_Content"
  },
  WBP_Activity_Weapon_TeamPopUp = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Activity/Widget/Weapon/WBP_Activity_Weapon_TeamPopUp.WBP_Activity_Weapon_TeamPopUp'",
    ContentId = "WBP_Activity_Weapon_TeamPopUp"
  },
  WBP_Appearance_Archive_FenghuaDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Appearance/Widget/Archive/WBP_Appearance_Archive_FenghuaDialog.WBP_Appearance_Archive_FenghuaDialog'",
    ContentId = "WBP_Appearance_Archive_FenghuaDialog"
  },
  WBP_Appearance_ImportDyeDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Appearance/Widget/Import/WBP_Appearance_ImportDyeDialog.WBP_Appearance_ImportDyeDialog'",
    ContentId = "WBP_Appearance_ImportDyeDialog"
  },
  WBP_Armory_AttrRestraintDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Armory/Widget/Unit/WBP_Armory_AttrRestraintDialog.WBP_Armory_AttrRestraintDialog'",
    ContentId = "WBP_Armory_AttrRestraintDialog"
  },
  WBP_Armory_DefinitionDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Armory/Widget/CharSkill/WBP_Armory_DefinitionDialog.WBP_Armory_DefinitionDialog'",
    ContentId = "WBP_Armory_DefinitionDialog"
  },
  WBP_Armory_Dye_Num = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Armory/Widget/Dye/WBP_Armory_DyeCostDialog.WBP_Armory_DyeCostDialog'",
    ContentId = "WBP_Armory_Dye_Num"
  },
  WBP_Armory_FXDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Armory/Widget/Unit/WBP_Armory_FXDialog.WBP_Armory_FXDialog'",
    ContentId = "WBP_Armory_FXDialog"
  },
  WBP_Armory_Incarnon_ActiveDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Armory/Widget/Incarnon/WBP_Armory_Incarnon_ActiveDialog.WBP_Armory_Incarnon_ActiveDialog'",
    ContentId = "WBP_Armory_Incarnon_ActiveDialog"
  },
  WBP_Armory_Incarnon_DescDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Armory/Widget/Incarnon/WBP_Armory_Incarnon_DescDialog.WBP_Armory_Incarnon_DescDialog'",
    ContentId = "WBP_Armory_Incarnon_DescDialog"
  },
  WBP_Armory_PosInfoDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Armory/Widget/Unit/WBP_Armory_PosInfoDialog.WBP_Armory_PosInfoDialog'",
    ContentId = "WBP_Armory_PosInfoDialog"
  },
  WBP_Bag_OptionalAvatar_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Bag/Widget/Optional/WBP_Bag_OptionalAvatar.WBP_Bag_OptionalAvatar'",
    ContentId = "WBP_Bag_OptionalAvatar_Content"
  },
  WBP_Bag_OptionalGift_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Bag/Widget/Optional/WBP_Bag_OptionalGift.WBP_Bag_OptionalGift'",
    ContentId = "WBP_Bag_OptionalGift_Content"
  },
  WBP_Bag_OptionalProp_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Bag/Widget/Optional/WBP_Bag_OptionalProp.WBP_Bag_OptionalProp'",
    ContentId = "WBP_Bag_OptionalProp_Content"
  },
  WBP_BattleSolutionPart = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Battle/Mobile/Unit/WBP_BattleSolutionPart_M.WBP_BattleSolutionPart_M'",
    ContentId = "WBP_BattleSolutionPart"
  },
  WBP_Chat_ChannelContent = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Chat/Widget/Channel/WBP_Chat_ChannelContent.WBP_Chat_ChannelContent'",
    ContentId = "WBP_Chat_ChannelContent"
  },
  WBP_Com_Dialog_CollectReward = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/Reward/WBP_Com_Dialog_CollectReward.WBP_Com_Dialog_CollectReward'",
    ContentId = "WBP_Com_Dialog_CollectReward"
  },
  WBP_Experience_BuffDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Experience/PC/WBP_Experience_Dialog.WBP_Experience_Dialog'",
    ContentId = "WBP_Experience_BuffDialog"
  },
  WBP_Experience_EXDialog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Experience/PC/WBP_Experience_EXDialog.WBP_Experience_EXDialog'",
    ContentId = "WBP_Experience_EXDialog"
  },
  WBP_Forging_ExchangePart_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Forging/Widget/Convert/WBP_Forging_ExchangePart.WBP_Forging_ExchangePart'",
    ContentId = "WBP_Forging_ExchangePart_Content"
  },
  WBP_Gacha_DetailContent_Skin = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/GachaNew/Widget/Detail/WBP_Gacha_DetailContent'",
    ContentId = "WBP_Gacha_DetailContent_Skin"
  },
  WBP_Gacha_DetailHistoryContent_Skin = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/GachaNew/Widget/Detail/WBP_Gacha_DetailHistoryContent'",
    ContentId = "WBP_Gacha_DetailHistoryContent_Skin"
  },
  WBP_Gift_Condition = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Gift/Widget/WBP_Gift_ShopTarget_ConditionContent'",
    ContentId = "WBP_Gift_Condition"
  },
  WBP_Gift_ShopTarget = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Gift/Widget/WBP_Gift_ShopTarget_ChooseContent'",
    ContentId = "WBP_Gift_ShopTarget"
  },
  WBP_Gift_ShopTarget_ChooseFriendContent = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Gift/Widget/WBP_Gift_ShopTarget_ChooseFriendContent'",
    ContentId = "WBP_Gift_ShopTarget_ChooseFriendContent"
  },
  WBP_Guild_Boss_DialogAssistPlayer_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Guild/Widget/Boss/DialogAssist/WBP_Guild_Boss_DialogAssistPlayer.WBP_Guild_Boss_DialogAssistPlayer'",
    ContentId = "WBP_Guild_Boss_DialogAssistPlayer_Content"
  },
  WBP_Guild_DialogApplyList = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Guild/Widget/Apply/WBP_Guild_DialogApplyList.WBP_Guild_DialogApplyList'",
    ContentId = "WBP_Guild_DialogApplyList"
  },
  WBP_Guild_DialogDetails_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Guild/Widget/Dialog/WBP_Guild_DialogDetails.WBP_Guild_DialogDetails'",
    ContentId = "WBP_Guild_DialogDetails_Content"
  },
  WBP_Guild_DialogRole_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Guild/Widget/Dialog/WBP_Guild_DialogRole.WBP_Guild_DialogRole'",
    ContentId = "WBP_Guild_DialogRole_Content"
  },
  WBP_Guild_Dialog_EditSign = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Guild/Widget/Sign/WBP_Guild_Dialog_EditSign.WBP_Guild_Dialog_EditSign'",
    ContentId = "WBP_Guild_Dialog_EditSign"
  },
  WBP_Guild_RewardPreview_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Guild/Widget/RewardPreview/WBP_Guild_RewardPreview.WBP_Guild_RewardPreview'",
    ContentId = "WBP_Guild_RewardPreview_Content"
  },
  WBP_Login_OverSeaSeverContent = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Login/Widget/WBP_Login_OverSeaSeverContent.WBP_Login_OverSeaSeverContent'",
    ContentId = "WBP_Login_OverSeaSeverContent"
  },
  WBP_PersonalInfo_Title_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/PersonalInfo/Widget/Title/WBP_PersonalInfo_Title_Content.WBP_PersonalInfo_Title_Content'",
    ContentId = "WBP_PersonalInfo_Title_Content"
  },
  WBP_Pet_skill_Preview = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Armory/Widget/Pet/WBP_Armory_Pet_InfoDialog.WBP_Armory_Pet_InfoDialog'",
    ContentId = "WBP_Pet_skill_Preview"
  },
  WBP_Play_Task_RewardPreview = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Play/Widget/Task/WBP_Play_Task_RewardPreview.WBP_Play_Task_RewardPreview'",
    ContentId = "WBP_Play_Task_RewardPreview"
  },
  WBP_Season_Bag_DialogAttribute = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/Bag/Dialog/WBP_Season_Bag_DialogAttribute.WBP_Season_Bag_DialogAttribute'",
    ContentId = "WBP_Season_Bag_DialogAttribute"
  },
  WBP_Season_Bag_DialogMaterial = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/Bag/Dialog/WBP_Season_Bag_DialogMaterial.WBP_Season_Bag_DialogMaterial'",
    ContentId = "WBP_Season_Bag_DialogMaterial"
  },
  WBP_Season_Bag_DialogPhantomAttribute = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/Bag/Dialog/WBP_Season_Bag_DialogPhantomAttribute.WBP_Season_Bag_DialogPhantomAttribute'",
    ContentId = "WBP_Season_Bag_DialogPhantomAttribute"
  },
  WBP_Season_Bag_DialogPreview = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/Bag/Dialog/WBP_Season_Bag_DialogPreview.WBP_Season_Bag_DialogPreview'",
    ContentId = "WBP_Season_Bag_DialogPreview"
  },
  WBP_Season_Bag_DialogReplaceEntry = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/Bag/Dialog/WBP_Season_Bag_DialogReplaceEntry.WBP_Season_Bag_DialogReplaceEntry'",
    ContentId = "WBP_Season_Bag_DialogReplaceEntry"
  },
  WBP_Season_Bag_DialogSelectEntry_01 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/Bag/Dialog/WBP_Season_Bag_DialogSelectEntry_01.WBP_Season_Bag_DialogSelectEntry_01'",
    ContentId = "WBP_Season_Bag_DialogSelectEntry_01"
  },
  WBP_Season_Bag_DialogSelectEntry_02 = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/Bag/Dialog/WBP_Season_Bag_DialogSelectEntry_02.WBP_Season_Bag_DialogSelectEntry_02'",
    ContentId = "WBP_Season_Bag_DialogSelectEntry_02"
  },
  WBP_Season_Bag_DialogTemporaryBackpack = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/Bag/Dialog/WBP_Season_Bag_DialogTemporaryBackpack.WBP_Season_Bag_DialogTemporaryBackpack'",
    ContentId = "WBP_Season_Bag_DialogTemporaryBackpack"
  },
  WBP_Season_Quest_DialogBuff = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/Quest/WBP_Season_Quest_DialogBuff.WBP_Season_Quest_DialogBuff'",
    ContentId = "WBP_Season_Quest_DialogBuff"
  },
  WBP_Season_TalentTree_Dialog_Detail = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/TalentTree/WBP_Season_TalentTree_Dialog_Detail.WBP_Season_TalentTree_Dialog_Detail'",
    ContentId = "WBP_Season_TalentTree_Dialog_Detail"
  },
  WBP_Season_TalentTree_Dialog_Experience = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Season/Widget/TalentTree/WBP_Season_TalentTree_Dialog_Experience.WBP_Season_TalentTree_Dialog_Experience'",
    ContentId = "WBP_Season_TalentTree_Dialog_Experience"
  },
  WBP_Set_MultipleLangContent = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Set/Widget/MultipleLang/WBP_Set_MultipleLangContent.WBP_Set_MultipleLangContent'",
    ContentId = "WBP_Set_MultipleLangContent"
  },
  WBP_Setting_EnhanceLog = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Set/Widget/WBP_Set_LogDialog.WBP_Set_LogDialog'",
    ContentId = "WBP_Setting_EnhanceLog"
  },
  WBP_Shop_Brithday = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/OverSea/WBP_Shop_Brithday'",
    ContentId = "WBP_Shop_Brithday "
  },
  WBP_Shop_GachaExchangePart_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/WBP_Shop_GachaExchangePart.WBP_Shop_GachaExchangePart'",
    ContentId = "WBP_Shop_GachaExchangePart_Content"
  },
  WBP_Shop_OptionalDialog_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/Optional/WBP_Shop_OptionalDialog.WBP_Shop_OptionalDialog'",
    ContentId = "WBP_Shop_OptionalDialog_Content"
  },
  WBP_Shop_RechargePart = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Shop/Widget/OverSea/WBP_Shop_RechargePart'",
    ContentId = "WBP_Shop_RechargePart"
  },
  WBP_SkinPreview_Suit = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Common/Dialog/Widget/WBP_Com_Dialog_Skin.WBP_Com_Dialog_Skin'",
    ContentId = "WBP_SkinPreview_Suit"
  },
  WBP_Task_Conflict_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Task/Widget/WBP_Task_Conflict_Content.WBP_Task_Conflict_Content'",
    ContentId = "WBP_Task_Conflict_Content"
  },
  WBP_Task_Dialog_Ticket_Content = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Task/Widget/WBP_Task_Dialog_Ticket.WBP_Task_Dialog_Ticket'",
    ContentId = "WBP_Task_Dialog_Ticket_Content"
  },
  WBP_Team_Recruit = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Team/Widget/Recruit/WBP_Team_Recruit.WBP_Team_Recruit'",
    ContentId = "WBP_Team_Recruit"
  },
  WBP_Team_RecruitShare = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Team/Widget/RecruitShare/WBP_Team_RecruitShare.WBP_Team_RecruitShare'",
    ContentId = "WBP_Team_RecruitShare"
  },
  WeaponResolve = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Bag/Widget/WBP_Bag_SellDialog.WBP_Bag_SellDialog'",
    ContentId = "WeaponResolve"
  },
  lineup_changes = {
    BPPath = "WidgetBlueprint'/Game/UI/WBP/Abyss/Widget/Dialog_Change/WBP_Abyss_DialogChange.WBP_Abyss_DialogChange'",
    ContentId = "lineup_changes"
  }
})
