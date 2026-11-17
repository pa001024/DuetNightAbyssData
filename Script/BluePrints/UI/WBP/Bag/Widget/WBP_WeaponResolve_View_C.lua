require("UnLua")
local StuffIconObject = require("BluePrints.UI.WBP.Bag.Widget.BagStuffIconObject")
local SeasonEquipItem = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipItem")
local SeasonEquipItemAsset = "/Game/UI/WBP/Common/Item/WBP_Com_Item_Season_M.WBP_Com_Item_Season_M_C"
local M = Class("BluePrints.UI.UI_PC.Common.Common_Dialog.Common_Dialog_ContentBase")

local function CreateSeasonEquipItemContent(Owner, StuffInfo)
  if not StuffInfo or StuffInfo.StuffType ~= "DNASeasonEquip" then
    return
  end
  local ItemUid = StuffInfo and (StuffInfo.DNASeasonItemUid or StuffInfo.ItemUid or StuffInfo.Uuid)
  if not ItemUid or "" == ItemUid then
    return
  end
  return SeasonEquipItem.CreateItemContent(StuffInfo.Avatar or GWorld:GetAvatar(), ItemUid, {ParentWidget = Owner, bSkipComparison = true})
end

local function GetSeasonEquipContents(Owner, StuffInfoList)
  local Contents = {}
  for Index, StuffInfo in ipairs(StuffInfoList or {}) do
    local Content = CreateSeasonEquipItemContent(Owner, StuffInfo)
    if not Content then
      return nil
    end
    Contents[Index] = Content
  end
  return #Contents > 0 and Contents or nil
end

function M:InitContent(Params, PopupData, Owner)
  M.Super.InitContent(self, Params, PopupData, Owner)
  self.StuffInfoList = Params.StuffInfoList
  self.RewardList = Params.RewardList
  self:InitBaseInfo(Params.LeftText, Params.RightText, Params.IsShowEmptyText)
  self:InitAllWeaponInfo()
  self:InitAllRewardInfo()
end

function M:InitBaseInfo(LeftText, RightText, bIsShowEmptyText)
  self.Text_ForSale:SetText(LeftText)
  self.Text_Gain:SetText(RightText)
  if bIsShowEmptyText then
    self.Text_SellLimit:SetText(GText("UI_Bag_ModExtract_NotGet"))
    self.WidgetSwitcher_Empty:SetActiveWidgetIndex(1)
  else
    self.WidgetSwitcher_Empty:SetActiveWidgetIndex(0)
  end
end

function M:InitAllWeaponInfo()
  local AllStuffCount = #self.StuffInfoList
  local SeasonContents = GetSeasonEquipContents(self, self.StuffInfoList)
  if self.DefaultForSaleEntryWidgetClass == nil then
    self.DefaultForSaleEntryWidgetClass = self.List_ForSale.EntryWidgetClass
  end
  if AllStuffCount < 4 then
    self.WB_ForSale:ClearChildren()
    for Index, StuffInfo in ipairs(self.StuffInfoList) do
      if SeasonContents then
        local Item = UIManager(self):CreateWidget(SeasonEquipItemAsset)
        self.WB_ForSale:AddChildToWrapBox(Item)
        Item:Init(SeasonContents[Index])
      else
        local ItemObject = StuffIconObject:CreateBagItemContent(StuffInfo)
        ItemObject.IsShowDetails = true
        local Item = UIManager(self):CreateWidget("/Game/UI/WBP/Bag/Widget/WBP_Bag_Item.WBP_Bag_Item")
        self.WB_ForSale:AddChildToWrapBox(Item)
        Item:Init(ItemObject)
      end
    end
    self.WidgetSwitcher_State:SetActiveWidgetIndex(1)
  else
    self.List_ForSale:ClearListItems()
    if SeasonContents then
      self.List_ForSale.EntryWidgetClass = LoadClass(SeasonEquipItemAsset)
      for _, Content in ipairs(SeasonContents) do
        self.List_ForSale:AddItem(Content)
      end
    else
      self.List_ForSale.EntryWidgetClass = self.DefaultForSaleEntryWidgetClass
      for _, StuffInfo in ipairs(self.StuffInfoList) do
        local ItemObject = StuffIconObject:CreateBagItemContent(StuffInfo)
        ItemObject.IsShowDetails = true
        self.List_ForSale:AddItem(ItemObject)
      end
    end
    self.WidgetSwitcher_State:SetActiveWidgetIndex(0)
    self:AddTimer(0.1, function()
      if UIUtils.GetMaxScrollOffsetOfListView(self.List_ForSale) > 0 then
        self:ShowGamepadScrollBtn(true)
      else
        self:ShowGamepadScrollBtn(false)
      end
    end)
  end
end

function M:InitAllRewardInfo()
  self.WB_Gain:ClearChildren()
  for Index, RewardInfo in ipairs(self.RewardList) do
    RewardInfo.StuffCount = RewardInfo.Count
    local ItemObject = StuffIconObject:CreateBagItemContent(RewardInfo)
    ItemObject.IsShowDetails = true
    local Item = self:CreateWidgetNew("ComItemUniversalL")
    self.WB_Gain:AddChildToWrapBox(Item)
    Item:Init(ItemObject)
  end
end

function M:OnContentAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InAnalogInputEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  local AddOffset = UKismetInputLibrary.GetAnalogValue(InAnalogInputEvent) * 0.1
  if InKeyName == UIConst.GamePadKey.RightAnalogY then
    local CurScrollOffset = self.List_ForSale:GetScrollOffset()
    local ScrollOffset = math.clamp(CurScrollOffset - AddOffset, 0, UIUtils.GetMaxScrollOffsetOfListView(self.List_ForSale))
    self.List_ForSale:SetScrollOffset(ScrollOffset)
  end
end

return M
