require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogItem_Base_C")

function M:Initialize(Initializer)
  M.Super.Initialize(self, Initializer)
  self.bHoverFocused = false
end

local function ResourceNameFrame(ItemId)
  local ResourceRows = DataMgr and DataMgr.Resource or {}
  local Resource = ResourceRows[ItemId]
  local RarityId = Resource and Resource.Rarity
  if type(RarityId) == "number" and RarityId >= 1 and RarityId <= 6 then
    return RarityId
  end
  return 0
end

function M:RefreshNameColor(Info)
  SeasonBagUI.SetNameColor(self, SeasonBagUI.Get(self, "Text_Name"), ResourceNameFrame(Info and Info.ItemId))
end

function M:RefreshItem(Info)
  local Name = SeasonBagUI.Get(self, "Text_Name")
  SeasonBagUI.SetText(Name, Info.Name or SeasonBagUI.Text(Info.NameKey))
  self:RefreshNameColor(Info)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Count"), Info.Count)
  local Item = SeasonBagUI.Get(self, "Item")
  if not (Info.ItemId and IsValid(Item)) or not Item.Init then
    return
  end
  self.ItemContent = SeasonBagUI.ResourceContent(Info.ItemId, {
    Count = nil,
    IsShowDetails = true,
    HandleMouseDown = true,
    bIgnoreHoverReopenWhenOpen = true,
    ParentWidget = self,
    ItemDetailKeyDownEvent = {
      Obj = self,
      Callback = self.OnDetailsKeyDown
    },
    OnAccessFocusChanged = {
      Obj = self,
      Callback = self.OnAccessFocusChanged
    }
  })
  Item:Init(self.ItemContent)
  Item.bIsFocusable = false
  if IsValid(Item.Item) then
    Item.Item.bIsFocusable = false
  end
end

function M:RefreshHover(bFocused)
  local bGamepad = UIUtils.IsGamepadInput()
  local bHover = bFocused and not self.bEntryEmpty and bGamepad
  local Animation = self.Hover
  if not IsValid(Animation) or self.bHoverFocused == bHover then
    return
  end
  self.bHoverFocused = bHover
  if bHover then
    self:PlayAnimation(Animation)
    return
  end
  self:PlayAnimationReverse(Animation)
end

function M:OnFocusReceived(MyGeometry, InFocusEvent)
  self:RefreshHover(true)
  return M.Super.OnFocusReceived(self, MyGeometry, InFocusEvent)
end

function M:OnRemovedFromFocusPath(InFocusEvent)
  self:RefreshHover(false)
  M.Super.OnRemovedFromFocusPath(self, InFocusEvent)
end

function M:OnEntryRefreshed()
  self:RefreshHover(self:HasKeyboardFocus())
end

function M:Destruct()
  self.bHoverFocused = nil
  M.Super.Destruct(self)
end

return M
