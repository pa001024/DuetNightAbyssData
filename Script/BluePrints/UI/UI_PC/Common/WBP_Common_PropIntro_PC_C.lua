require("UnLua")
local StrLib = require("BluePrints.Common.DataStructure")
local Deque = StrLib.Deque
local M = Class({
  "BluePrints.UI.BP_UIState_C"
})

function M:Construct()
  self.UITopTipsList = Deque.New()
  self.ItemDataInfoDict = {}
  self:BindToAnimationFinished(self.In, {
    self,
    self.PlayOutAnim
  })
  self:AddInputMethodChangedListen()
  self.Btn.OnHovered:Add(self, self.OnBtnHovered)
  self.Btn.OnUnhovered:Add(self, self.OnBtnUnhovered)
  self.Btn.OnPressed:Add(self, self.OnBtnPressed)
  self.Btn.OnReleased:Add(self, self.OnBtnReleased)
  self.Text_Hint:SetText(GText("UI_Read_Click"))
  self:SetVisibility(ESlateVisibility.Collapsed)
end

function M:Destruct()
  self.bShowing = false
  self.ItemType = nil
  self.ItemId = nil
  self.ItemDataInfoDict = {}
  self.RandomEquipUniqueId = nil
  M.Super.Destruct(self)
end

function M:ShowPickupItem(PickUpItemInfo)
  if not PickUpItemInfo then
    return
  end
  if PickUpItemInfo.ItemType == "RandomEquip" then
    self:ShowRandomEquipItem(PickUpItemInfo)
    return
  end
  if PickUpItemInfo then
    self.ItemType = PickUpItemInfo.ItemType
    self.ItemId = PickUpItemInfo.ItemId
    self.ItemCount = PickUpItemInfo.ItemCount
    assert(DataMgr[self.ItemType][self.ItemId], "传入掉落物的信息不存在：Type:" .. self.ItemType .. " Id:" .. self.ItemId)
    self.bShowing = true
    self.bHover = false
    if PickUpItemInfo.IsNew then
      self.New:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self.New:SetVisibility(ESlateVisibility.Collapsed)
    end
    local IconPath = ItemUtils.GetItemIconPath(self.ItemId, self.ItemType)
    local CurrentId = self.ItemId
    UE.UResourceLibrary.LoadObjectAsync(self, IconPath, {
      self,
      function(self, IconObj)
        if IconObj and CurrentId == self.ItemId then
          self.Icon_Prop:SetBrushResourceObject(IconObj)
        end
      end
    })
    self.Text_Num:SetText(self.ItemCount)
    self.Panel_Num:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.WidgetSwitcher_State:SetActiveWidgetIndex(0)
    local ItemData = DataMgr[self.ItemType][self.ItemId]
    local ItemName = ItemUtils:GetDropName(self.ItemId, self.ItemType)
    self.Text_Name:SetText(GText(ItemName))
    self.SizeBox_ItemType:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.PetFX:SetVisibility(ESlateVisibility.Collapsed)
    if self.ItemType == "Pet" then
      self.PetFX:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      if 1 == DataMgr.Pet[self.ItemId].PetType then
        self.WidgetSwitcher_State:SetActiveWidgetIndex(2)
        self:SetPetStar(DataMgr.Pet[self.ItemId].Rarity)
      else
        self.WidgetSwitcher_State:SetActiveWidgetIndex(3)
        self.WB_PetEntry:ClearChildren()
        for _, v in pairs(PickUpItemInfo.AdditionalParam.AffixList) do
          if DataMgr.PetEntry[v] then
            local Widget = UIManager(self):_CreateWidgetNew("PetEntryItemDetails")
            assert(DataMgr.PetEntry[v].IconS, "未配置宠物天赋Icons", v)
            Widget.Icon_Entry:SetBrushResourceObject(LoadObject(DataMgr.PetEntry[v].IconS))
            Widget.Text_Entry:SetText(GText(DataMgr.PetEntry[v].PetEntryName))
            if 3 == DataMgr.PetEntry[v].Rarity then
              Widget.Icon_Entry:SetColorAndOpacity(Widget.Blue)
            elseif 4 == DataMgr.PetEntry[v].Rarity then
              Widget.Icon_Entry:SetColorAndOpacity(Widget.Purple)
            elseif 5 == DataMgr.PetEntry[v].Rarity then
              Widget.Icon_Entry:SetColorAndOpacity(Widget.Yellow)
            end
            self.WB_PetEntry:AddChild(Widget)
          end
        end
      end
      local Rarity = ItemUtils.GetItemRarity(self.ItemId, self.ItemType)
      self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self:PlayInAnim(Rarity, PickUpItemInfo.AdditionalParam.IsPremium)
      AudioManager(self):PlayUISound(self, "event:/ui/common/pick_up_item_add_important", nil, nil)
      return
    end
    if PickUpItemInfo.IsNew and ItemData.FunctionDes then
      self.Text_ItemType:SetText(GText(ItemData.FunctionDes))
    else
      self.SizeBox_ItemType:SetVisibility(ESlateVisibility.Collapsed)
    end
    self.IsRead = ItemData and ItemData.Type == "Read"
    if self.IsRead then
      self.WidgetSwitcher_State:SetActiveWidgetIndex(1)
      self.Panel_Num:SetVisibility(ESlateVisibility.Collapsed)
      self.SizeBox_ItemType:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self.Text_Hint:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    else
      self.Panel_Num:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self.Text_Hint:SetVisibility(ESlateVisibility.Collapsed)
    end
    if self.IsRead and (UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad or CommonUtils.GetDeviceTypeByPlatformName(self) == "PC") then
      self:ListenForInputAction("ItemDetail", UE4.EInputEvent.IE_Pressed, true, {
        self,
        self.TryToViewItemDetail
      })
      if UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad then
        self:InitGamepadView()
      else
        self:InitPCView()
      end
      self.Text_Hint:SetVisibility(ESlateVisibility.Collapsed)
      self.Panel_Check:SetVisibility(ESlateVisibility.Visible)
    else
      self:StopListeningForAllInputActions()
      self.Panel_Check:SetVisibility(ESlateVisibility.Collapsed)
    end
    local Rarity = ItemUtils.GetItemRarity(self.ItemId, self.ItemType)
    self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self:PlayInAnim(Rarity)
    AudioManager(self):PlayUISound(self, "event:/ui/common/pick_up_item_add_important", nil, nil)
  end
end

function M:ShowRandomEquipItem(PickUpItemInfo)
  local AdditionalParam = PickUpItemInfo.AdditionalParam
  local DropInstance = AdditionalParam and AdditionalParam.DropInstance
  local Info = self:GetRandomEquipDisplayInfo(AdditionalParam)
  if not Info then
    DebugPrint("RandomEquip: 展示数据缺失，跳过显示")
    return
  end
  self.ItemType = PickUpItemInfo.ItemType
  self.ItemId = PickUpItemInfo.ItemId
  self.ItemCount = PickUpItemInfo.ItemCount or 1
  self.RandomEquipUniqueId = DropInstance and DropInstance.UniqueId
  self.bShowing = true
  self.bHover = false
  self.IsRead = false
  local CurrentKey = self.RandomEquipUniqueId
  if Info.EquipIcon and Info.EquipIcon ~= "" then
    UE.UResourceLibrary.LoadObjectAsync(self, Info.EquipIcon, {
      self,
      function(Owner, IconObj)
        if IconObj and Owner.RandomEquipUniqueId == CurrentKey then
          Owner.Icon_Prop:SetBrushResourceObject(IconObj)
        end
      end
    })
  else
    self.Icon_Prop:SetBrushResourceObject(nil)
    DebugPrint("RandomEquip: 图标为空，IconSource=", tostring(Info.EquipIconSource))
  end
  self.Text_Name:SetText(Info.SlotNameText or "")
  self.Text_ItemType:SetText(Info.EquipTypeName or "")
  self.SizeBox_ItemType:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self.Panel_Num:SetVisibility(ESlateVisibility.Collapsed)
  self.New:SetVisibility(ESlateVisibility.Collapsed)
  self.PetFX:SetVisibility(ESlateVisibility.Collapsed)
  self.Text_Hint:SetVisibility(ESlateVisibility.Collapsed)
  self.Panel_Check:SetVisibility(ESlateVisibility.Collapsed)
  self:StopListeningForAllInputActions()
  self.WidgetSwitcher_State:SetActiveWidgetIndex(0)
  self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self:PlayInAnim(Info.ShowRarityId)
  AudioManager(self):PlayUISound(self, "event:/ui/common/pick_up_item_add_important", nil, nil)
end

function M:PlayInAnim(Rarity, bSpecialColor)
  local RarityWidget = self.VX_Bg_glowline
  self.VX_Bg_glowline:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self.VX_Bg_Colorful:SetVisibility(ESlateVisibility.Collapsed)
  if bSpecialColor then
    self.VX_Bg_Colorful:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.VX_Bg_glowline:SetVisibility(ESlateVisibility.Collapsed)
  end
  local FontMaterial = self.Text_Name:GetDynamicFontMaterial()
  local QualityMaterial = self.Bg_Quality:GetDynamicMaterial()
  FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_0)
  if FontMaterial then
    if 10 == Rarity then
      QualityMaterial:SetTextureParameterValue("MainTex", self.DarkGold or self.Yellow)
      RarityWidget:SetColorAndOpacity(self.Glow_DarkGold or self.Glow_Yellow)
      self.VX_Bg_glow:SetColorAndOpacity(self.Glow_DarkGold or self.Glow_Yellow)
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_10 or self.Img_Text_5)
    elseif 5 == Rarity then
      QualityMaterial:SetTextureParameterValue("MainTex", self.Yellow)
      RarityWidget:SetColorAndOpacity(self.Glow_Yellow)
      self.VX_Bg_glow:SetColorAndOpacity(self.Glow_Yellow)
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_5)
    elseif 4 == Rarity then
      QualityMaterial:SetTextureParameterValue("MainTex", self.Purple)
      RarityWidget:SetColorAndOpacity(self.Glow_Purple)
      self.VX_Bg_glow:SetColorAndOpacity(self.Glow_Purple)
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_4)
    elseif 3 == Rarity then
      QualityMaterial:SetTextureParameterValue("MainTex", self.Blue)
      RarityWidget:SetColorAndOpacity(self.Glow_Blue)
      self.VX_Bg_glow:SetColorAndOpacity(self.Glow_Blue)
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_3)
    elseif 2 == Rarity then
      QualityMaterial:SetTextureParameterValue("MainTex", self.Green)
      RarityWidget:SetColorAndOpacity(self.Glow_Green)
      self.VX_Bg_glow:SetColorAndOpacity(self.Glow_Green)
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_2)
    else
      QualityMaterial:SetTextureParameterValue("MainTex", self.White)
      RarityWidget:SetColorAndOpacity(self.Glow_White)
      self.VX_Bg_glow:SetColorAndOpacity(self.Glow_White)
      FontMaterial:SetTextureParameterValue("IconTex", self.Img_Text_1)
    end
  end
  self:PlayAnimation(self.In)
end

function M:SetPetStar(StarNum)
  if not StarNum then
    return
  end
  for i = 1, 6 do
    local str = "Star_" .. i
    local StarWidget = self[str]
    if StarWidget then
      if i <= StarNum then
        StarWidget:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      else
        StarWidget:SetVisibility(ESlateVisibility.Collapsed)
      end
    end
  end
end

function M:PopSpecialDropQueue()
  local BattleMain = UIManager(self):GetUIObj("BattleMain")
  if not BattleMain or not BattleMain.Pos_SpecialDrops then
    DebugPrint("ZDX_找不到BattleMain或特殊掉落物UI")
    return
  end
  if self.UITopTipsList:IsEmpty() then
    BattleMain:SetSubSystemVisibility("Pos_SpecialDrops", ESlateVisibility.Collapsed)
    return
  end
  BattleMain:SetSubSystemVisibility("Pos_SpecialDrops", ESlateVisibility.SelfHitTestInvisible)
  local TopTipsInfo = self.UITopTipsList:Get(1)
  local TopKey = TopTipsInfo.Key or TopTipsInfo.ItemId
  local TopItemInfo = self.ItemDataInfoDict[TopTipsInfo.ItemType][TopKey]
  if self.bShowing then
    return
  end
  self:ShowPickupItem(TopItemInfo)
  self.UITopTipsList:PopFront()
  self.ItemDataInfoDict[TopTipsInfo.ItemType][TopKey] = nil
end

function M:TryToViewItemDetail()
  if not self.IsRead then
    return
  end
  UIManager(self):LoadUINew("ItemInformation", self.ItemId, "Read")
end

function M:OnBtnHovered()
  if not self.IsRead then
    return
  end
  self.bHover = true
  EMUIAnimationSubsystem:EMPlayAnimation(self, self.Hover)
end

function M:OnBtnUnhovered()
  if not self.IsRead then
    return
  end
  self.bHover = false
  EMUIAnimationSubsystem:EMPlayAnimation(self, self.UnHover)
end

function M:OnBtnPressed()
  if not self.IsRead then
    return
  end
  EMUIAnimationSubsystem:EMPlayAnimation(self, self.Press)
end

function M:OnBtnReleased()
  if not self.IsRead then
    return
  end
  if self.bHover and self.bShowing then
    EMUIAnimationSubsystem:EMPlayAnimation(self, self.Click)
  else
    EMUIAnimationSubsystem:EMPlayAnimation(self, self.Normal)
  end
end

function M:PlayOutAnim()
  local function func()
    self.bShowing = false
    
    self:StopListeningForAllInputActions()
    EMUIAnimationSubsystem:EMPlayAnimation(self, self.Out)
  end
  
  self:AddTimer(3, func, false, nil, "PlayOutAnim")
end

function M:OnAnimationFinished(Anim)
  if Anim == self.Click then
    self:TryToViewItemDetail()
  elseif Anim == self.UnHover then
    EMUIAnimationSubsystem:EMPlayAnimation(self, self.Normal)
  elseif Anim == self.Out then
    self.bShowing = false
    self:PopSpecialDropQueue()
  end
end

function M:OnUpdateUIStyleByInputTypeChange(CurInputDevice, CurGamepadName)
  if CurInputDevice == UE4.ECommonInputType.Gamepad then
    self:InitGamepadView(CurGamepadName)
  elseif CurInputDevice == UE4.ECommonInputType.MouseAndKeyboard then
    self:InitPCView(CurGamepadName)
  end
end

function M:InitGamepadView(CurGamepadName)
  if self.IsRead then
    local IconList = UIUtils.GetIconListByActionName("ItemDetail")
    local KeyInfos = {}
    for _, v in ipairs(IconList) do
      table.insert(KeyInfos, {
        Type = "Img",
        ImgShortPath = v,
        Owner = self
      })
    end
    self.Key_Check:CreateSubKeyDesc({
      KeyInfoList = KeyInfos,
      Desc = GText("UI_CTL_Read"),
      Type = "Add"
    })
  end
end

function M:InitPCView()
  if self.IsRead then
    self.Key_Check:CreateCommonKey({
      KeyInfoList = {
        {
          Type = "Text",
          Text = CommonUtils:GetActionMappingKeyName("ItemDetail")
        }
      },
      Desc = GText("UI_CTL_Read")
    })
  end
end

M.RandomEquipTypeTextId = "UI_DNASeasonEquip_EquipTypeName"
M.RandomEquipRarityStyle = {
  [1] = {
    Rarity = 1,
    ColorKey = "White",
    QualityTexName = "White",
    GlowName = "Glow_White",
    FontTexName = "Img_Text_1"
  },
  [2] = {
    Rarity = 2,
    ColorKey = "Green",
    QualityTexName = "Green",
    GlowName = "Glow_Green",
    FontTexName = "Img_Text_2"
  },
  [3] = {
    Rarity = 3,
    ColorKey = "Blue",
    QualityTexName = "Blue",
    GlowName = "Glow_Blue",
    FontTexName = "Img_Text_3"
  },
  [4] = {
    Rarity = 4,
    ColorKey = "Purple",
    QualityTexName = "Purple",
    GlowName = "Glow_Purple",
    FontTexName = "Img_Text_4"
  },
  [5] = {
    Rarity = 5,
    ColorKey = "Yellow",
    QualityTexName = "Yellow",
    GlowName = "Glow_Yellow",
    FontTexName = "Img_Text_5"
  },
  [10] = {
    Rarity = 10,
    ColorKey = "DarkGold",
    QualityTexName = "DarkGold",
    GlowName = "Glow_DarkGold",
    FontTexName = "Img_Text_10",
    DefaultColorRGBA = {
      0.78,
      0.62,
      0.3,
      1
    }
  }
}

function M:GetRandomEquipRarityStyle(ShowRarityId)
  local Style = M.RandomEquipRarityStyle[ShowRarityId]
  if Style then
    return Style
  end
  DebugPrint("RandomEquip: 未配置的显示稀有度，回退到白色，ShowRarityId=", tostring(ShowRarityId))
  return M.RandomEquipRarityStyle[1]
end

function M:GetRandomEquipRarityColor(ShowRarityId)
  local Style = self:GetRandomEquipRarityStyle(ShowRarityId)
  if not Style then
    return nil
  end
  local WidgetColor = Style.ColorKey and self[Style.ColorKey]
  if WidgetColor then
    return WidgetColor
  end
  local RGBA = Style.DefaultColorRGBA
  if RGBA then
    return FLinearColor(RGBA[1], RGBA[2], RGBA[3], RGBA[4])
  end
  return nil
end

function M:GetRandomEquipDisplayInfo(AdditionalParam)
  local DropInstance = AdditionalParam and AdditionalParam.DropInstance
  local EquipData = DropInstance and DropInstance.Data
  if not EquipData then
    DebugPrint("RandomEquip: AdditionalParam 中缺少 DropInstance.Data")
    return nil
  end
  local Info = {
    IsValid = false,
    SeasonEquipInfo = EquipData,
    EquipIconId = EquipData.EquipIconId,
    UniqueEquipId = EquipData.UniqueEquipId,
    EquipSlotType = EquipData.EquipSlotType,
    RarityId = EquipData.RarityId,
    EquipTypeName = GText(M.RandomEquipTypeTextId)
  }
  
  local function IsEmptyPath(Path)
    return nil == Path or "" == Path
  end
  
  local UniqueEquipId = tonumber(EquipData.UniqueEquipId) or -1
  local EquipIconId = tonumber(EquipData.EquipIconId) or -1
  local IconPath, IconSource
  if UniqueEquipId > 0 then
    local UniqueConf = DataMgr.DNASeasonUniqueEquip[UniqueEquipId]
    IconPath = UniqueConf and UniqueConf.EquipIcon
    IconSource = "Unique"
    if IsEmptyPath(IconPath) then
      DebugPrint("RandomEquip: 暗金图标未配置，UniqueEquipId=", tostring(UniqueEquipId))
    end
  end
  if IsEmptyPath(IconPath) and EquipIconId > 0 then
    local IconConf = DataMgr.DNASeasonEquipIcon[EquipIconId]
    IconPath = IconConf and IconConf.EquipIcon
    IconSource = IconSource and IconSource .. "->Icon" or "Icon"
    if IsEmptyPath(IconPath) then
      DebugPrint("RandomEquip: 图标未配置，EquipIconId=", tostring(EquipIconId))
    end
  end
  if IsEmptyPath(IconPath) then
    local GenConf = EquipData.EquipGenerateGroupId and DataMgr.DNASeasonEquipGenerate[EquipData.EquipGenerateGroupId]
    IconPath = GenConf and GenConf.Icon
    IconSource = IconSource and IconSource .. "->Generate" or "Generate"
  end
  Info.EquipIcon = IconPath
  Info.EquipIconSource = IconSource
  local SlotConf = EquipData.EquipSlotType and DataMgr.DNASeasonEquipSlot[EquipData.EquipSlotType]
  if SlotConf and SlotConf.SlotName then
    Info.SlotName = SlotConf.SlotName
    Info.SlotNameText = GText(SlotConf.SlotName)
  else
    Info.SlotName = ""
    Info.SlotNameText = ""
    DebugPrint("RandomEquip: 部位名未配置，EquipSlotType=", tostring(EquipData.EquipSlotType))
  end
  local RarityConf = EquipData.RarityId and DataMgr.DNASeasonEquipRarity[EquipData.RarityId]
  if RarityConf and RarityConf.ShowRarityId then
    Info.ShowRarityId = RarityConf.ShowRarityId
  else
    Info.ShowRarityId = 1
    DebugPrint("RandomEquip: 稀有度未配置，RarityId=", tostring(EquipData.RarityId))
  end
  Info.RarityStyle = self:GetRandomEquipRarityStyle(Info.ShowRarityId)
  Info.IsValid = Info.EquipIcon ~= nil and Info.EquipIcon ~= ""
  return Info
end

return M
