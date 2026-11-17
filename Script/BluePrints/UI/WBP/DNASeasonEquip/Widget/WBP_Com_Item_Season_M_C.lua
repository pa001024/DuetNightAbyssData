require("UnLua")
local EquipItem = require("BluePrints.UI.WBP.DNASeasonEquip.DNASeasonEquipItem")
local M = Class({
  "BluePrints.UI.WBP.DNASeasonEquip.Widget.WBP_Com_Item_Season_Universal_C"
})
local SeasonEquipmentAsset = "/Game/UI/WBP/Common/Item/Widget/Season/WBP_Com_Item_Season_Equipment.WBP_Com_Item_Season_Equipment_C"

function M:RefreshSeasonEquipment()
  if not IsValid(self.Season_Equipment) then
    self.Season_Equipment = UIManager(self):CreateWidget(SeasonEquipmentAsset)
  end
  if IsValid(self.Season_Equipment) then
    self:AddWidgetToNode(self.Season_Equipment)
    self.Season_Equipment:Refresh(self.Content and self.Content.DNASeasonIconViewModel)
  end
end

function M:InitData(Content)
  if Content.Type == "Resource" or "Resource" == Content.ItemType then
    M.Super.InitData(self, Content)
    local MenuAnchor = self.Item and self.Item.ItemDetails_MenuAnchor
    if MenuAnchor then
      MenuAnchor.OverrideShowTipClass = nil
      MenuAnchor:InitializeSetUp(self, Content, true)
    end
    return
  end
  Content.Type = "DNASeasonEquip"
  Content.ItemType = "DNASeasonEquip"
  Content.IsShowDetails = true
  Content.bNotShowAccess = true
  Content.bIgnoreHoverReopenWhenOpen = true
  M.Super.InitData(self, Content)
  self.Item.ItemDetails_MenuAnchor.OverrideShowTipClass = LoadClass(EquipItem.AssetPaths.Tips)
  self.Item.ItemDetails_MenuAnchor:InitializeSetUp(self, Content, true)
end

function M:SetRarity(Rarity)
  if self.ItemType ~= "DNASeasonEquip" then
    return M.Super.SetRarity(self, Rarity)
  end
  local FrameRarity = EquipItem.GetItemFrameRarity(Rarity)
  if not FrameRarity then
    return M.Super.SetRarity(self, Rarity)
  end
  local ItemBg = not self.Item or self.Item.Item_BGPanel or self.Item.Item_BG
  local DynamicMaterial = ItemBg and ItemBg:GetDynamicMaterial()
  if not IsValid(DynamicMaterial) then
    return
  end
  DynamicMaterial:SetScalarParameterValue("Index", FrameRarity)
  DynamicMaterial:SetScalarParameterValue("Colorful_Alpha", 0.35)
  DynamicMaterial:SetScalarParameterValue("AddOpacity", 0)
  DynamicMaterial:SetScalarParameterValue("IconAddOpacity", 0)
  if self._MostRarityFX and self.WidgetMap and self.WidgetMap[self._MostRarityFX] then
    self:RemoveWidgetFromNode(self._MostRarityFX)
  end
end

function M:InitCompView()
  M.Super.InitCompView(self)
  self:RefreshSeasonEquipment()
end

function M:InitDNASeasonEquip(Avatar, ItemUid, Extra)
  local Content, Reason = EquipItem.CreateItemContent(Avatar, ItemUid, Extra)
  if not Content then
    return false, Reason
  end
  self:Init(Content)
  return true
end

return M
