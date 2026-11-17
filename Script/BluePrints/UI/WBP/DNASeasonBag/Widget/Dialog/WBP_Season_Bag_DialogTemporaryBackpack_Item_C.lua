require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local EquipItem = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipItem")
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogItem_Base_C")
M.bCanTake = true

local function LockFocus(Widget)
  if IsValid(Widget) then
    Widget.bIsFocusable = false
  end
end

function M:RefreshNameColor(Info)
  local RarityId = Info and Info.Rarity
  local Frame = 0
  if Info and Info.bEquip then
    Frame = EquipItem.GetItemFrameRarity(RarityId) or 1
  elseif type(RarityId) == "number" and RarityId >= 1 and RarityId <= 6 then
    Frame = RarityId
  end
  SeasonBagUI.SetNameColor(self, SeasonBagUI.Get(self, "Text_Name"), Frame)
end

function M:RefreshItem(Info)
  M.Super.RefreshItem(self, Info)
  self:RefreshNameColor(Info)
  self.ItemContent.bIgnoreHoverReopenWhenOpen = true
  self.ItemContent.ItemDetailKeyDownEvent = {
    Obj = self,
    Callback = self.OnDetailsKeyDown
  }
  local Item = SeasonBagUI.Get(self, "Item")
  if IsValid(Item) then
    local Entry = self
    Item.OnMouseEnterEvent = {
      Callback = function()
        if not IsValid(Entry) then
          return
        end
        local Dialog = Entry.Content and Entry.Content.OwnerPanel
        if Dialog and Dialog.RememberCursor then
          Dialog:RememberCursor(Entry.Content)
        end
      end
    }
  end
end

function M:OnMouseEnter(MyGeometry, MouseEvent)
  local Dialog = self.Content and self.Content.OwnerPanel
  if Dialog and Dialog.RememberCursor then
    Dialog:RememberCursor(self.Content)
  end
end

function M:RefreshLockedDetails(Info)
  local Item = SeasonBagUI.Get(self, "Item")
  if IsValid(Item) and Item.SetLock then
    Item:SetLock(Info.bLocked and 1 or 0)
  end
  local Tips = self.DetailsAnchor and self.DetailsAnchor.CommonItemDetails
  if IsValid(Tips) and Tips.SetFavoriteVisual then
    Tips:SetFavoriteVisual(Info.bLocked == true)
  end
end

function M:OnEntryRefreshed()
  LockFocus(SeasonBagUI.Get(self, "Item"))
  LockFocus(SeasonBagUI.Get(self, "Btn_Click"))
  LockFocus(SeasonBagUI.Get(self, "Controller_Receive"))
  self:RefreshReceiveKey(self:HasKeyboardFocus())
end

function M:RefreshReceiveKey(bFocused)
  local Key = SeasonBagUI.Get(self, "Controller_Receive")
  if not IsValid(Key) then
    return
  end
  local bShow = bFocused and not self.bEntryEmpty and UIUtils.IsGamepadInput()
  if bShow and Key.CreateGamepadKey then
    Key:CreateGamepadKey(UIConst.GamePadImgKey.FaceButtonTop)
  end
  Key:SetVisibility(bShow and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  local Dialog = self.Content and self.Content.OwnerPanel
  if Dialog and Dialog.RememberCursor then
    Dialog:RememberCursor(self.Content)
  end
  self:RefreshReceiveKey(true)
  return M.Super.OnFocusReceived(self, MyGeometry, InFocusEvent)
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  self:RefreshReceiveKey(false)
  M.Super.OnRemovedFromFocusPath(self, InFocusEvent)
end

return M
