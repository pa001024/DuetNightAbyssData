require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs, pairs, tostring = ipairs, pairs, _ENV.tostring
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local DropdownClickSoundEvent = "event:/ui/common/click"
local ShownFields = {
  "Name",
  "CharId",
  "CharLevel",
  "MeleeWeaponId",
  "MeleeWeaponLevel",
  "RangedWeaponId",
  "RangedWeaponLevel",
  "PetId",
  "PetLevel",
  "Phantom1Id",
  "Phantom2Id",
  "PhantomWeapon1Id",
  "PhantomWeapon2Id",
  "WheelIndex"
}
local BarAnims = {
  "Normal",
  "Hover",
  "UnHover",
  "Press",
  "Click"
}

local function SetSlotIcon(Slot, Category, Id, EmptyCategory)
  if not IsValid(Slot) then
    return
  end
  local Data = Id and DataMgr[Category][Id]
  local Icon = Data and (Data.Icon or "") or nil
  Slot:InitIcon(Icon and Category or EmptyCategory, Icon)
  SeasonBagUI.Show(Slot.Panel_Level, false)
end

local function SquadsKey(Squads)
  local Parts = {}
  for _, Squad in ipairs(Squads) do
    for _, Field in ipairs(ShownFields) do
      Parts[#Parts + 1] = tostring(Squad[Field])
    end
    Parts[#Parts + 1] = "|"
  end
  return table.concat(Parts, ",")
end

function M:Init(View, Owner)
  self.Owner = Owner
  SeasonBagUI.BindClick(SeasonBagUI.Get(self, "Btn_Click"), self, self.OnClickExpand)
  self:InitBarAnims()
  local List = SeasonBagUI.Get(self, "List_Default")
  if IsValid(List) then
    List.BP_OnItemClicked:Remove(self, self.OnListItemSelected)
    List.BP_OnItemClicked:Add(self, self.OnListItemSelected)
  end
  self.bHasSquads = View.Squad ~= nil
  if not self.bHasSquads then
    self:SetExpand(false)
    return
  end
  self.CurrentSquad = View.Squad.Index
  local Key = SquadsKey(View.Squads or {})
  if Key ~= self.SquadsKey then
    self.SquadsKey = Key
    self:BuildSquadList(View.Squads or {})
  end
  self:RefreshArmorySelected()
  self:ShowSquad(View.Squad)
  self:SetExpand(self.bExpand == true)
end

function M:BuildSquadList(Squads)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Title_Armory"), GText("UI_ArmourySquad_Title"))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Title_Default"), GText("UI_CustomSquad_Title"))
  local Qa = SeasonBagUI.Get(self, "Btn_Qa_Default")
  if not self.bQaReady and IsValid(Qa) and Qa.Init then
    Qa:Init({
      OwnerWidget = self,
      TextContent = GText("UI_CustomSquad_Tips"),
      OnMenuOpenChangedCallBack = self.OnQaOpenChanged
    })
    self.bQaReady = true
  end
  local Armory = SeasonBagUI.Get(self, "Team_Armory")
  if IsValid(Armory) and Armory.InitItemContent and Squads[1] then
    Armory:InitItemContent(Squads[1], self)
  end
  local List = SeasonBagUI.Get(self, "List_Default")
  if IsValid(List) then
    self.CurSelectContent = nil
    List:ClearListItems()
    for Position = 2, #Squads do
      List:AddItem(SeasonBagUI.Content({
        SquadInfo = Squads[Position],
        Parent = self
      }))
    end
  end
  self:InitNavigation()
end

function M:InitNavigation()
  local Armory, List = SeasonBagUI.Get(self, "Team_Armory"), SeasonBagUI.Get(self, "List_Default")
  if not (not self.bNavReady and IsValid(Armory)) or not IsValid(List) then
    return
  end
  self.bNavReady = true
  for _, Direction in ipairs({
    EUINavigation.Left,
    EUINavigation.Right
  }) do
    List:SetNavigationRuleBase(Direction, EUINavigationRule.Stop)
    Armory:SetNavigationRuleBase(Direction, EUINavigationRule.Stop)
  end
  List:SetNavigationRuleBase(EUINavigation.Down, EUINavigationRule.Stop)
  Armory:SetNavigationRuleBase(EUINavigation.Up, EUINavigationRule.Stop)
  List:SetNavigationRuleCustom(EUINavigation.Up, {
    self,
    function()
      return Armory
    end
  })
  Armory:SetNavigationRuleCustom(EUINavigation.Down, {
    self,
    function()
      self:FocusAt(1)
      return nil
    end
  })
end

function M:RefreshArmorySelected()
  local Armory = SeasonBagUI.Get(self, "Team_Armory")
  if not IsValid(Armory) or not Armory.Parent then
    return
  end
  if 0 == self.CurrentSquad and not Armory.IsSelected then
    Armory:UpSelected()
  elseif 0 ~= self.CurrentSquad and Armory.IsSelected then
    Armory.IsSelected = false
    Armory:PlayAnimation(Armory.Normal)
  end
end

function M:ShowSquad(Squad)
  SetSlotIcon(SeasonBagUI.Get(self, "Character"), "Char", Squad.CharId, "Empty")
  SetSlotIcon(SeasonBagUI.Get(self, "Melee"), "Weapon", Squad.MeleeWeaponId, "Empty")
  SetSlotIcon(SeasonBagUI.Get(self, "Range"), "Weapon", Squad.RangedWeaponId, "Empty")
  SetSlotIcon(SeasonBagUI.Get(self, "Pet"), "Pet", Squad.PetId, "EmptyPet")
  local Roulette = SeasonBagUI.Get(self, "Roulette")
  if IsValid(Roulette) then
    Roulette:SetWheelIcon(nil, Squad.WheelIndex or 1)
  end
end

function M:SetExpand(bExpand)
  if self.bExpand == true ~= (true == bExpand) then
    if self.Arrow_Change then
      if bExpand then
        self:PlayAnimationForward(self.Arrow_Change)
      else
        self:PlayAnimationReverse(self.Arrow_Change)
      end
    end
    self:PlayBarAnim(bExpand and "Click" or "Normal")
  end
  self.bExpand = bExpand
  SeasonBagUI.Show(SeasonBagUI.Get(self, "Panel_List"), bExpand)
  self:RefreshQaKey()
  if self.Owner and self.Owner.RefreshGamepadHints then
    self.Owner:RefreshGamepadHints()
  end
end

function M:PlayDropdownClickSound()
  AudioManager(self):PlayUISound(self, DropdownClickSoundEvent, nil, nil)
end

function M:OnClickExpand()
  self:PlayDropdownClickSound()
  if self.bExpand then
    self:Fold()
  else
    self:SetExpand(true)
  end
end

function M:InitBarAnims()
  local Bar = SeasonBagUI.Get(self, "Btn_Click")
  if self.bBarAnimReady or not IsValid(Bar) then
    return
  end
  self.bBarAnimReady = true
  Bar.OnHovered:Add(self, self.OnBarHovered)
  Bar.OnUnhovered:Add(self, self.OnBarUnhovered)
  Bar.OnPressed:Add(self, self.OnBarPressed)
  Bar.OnReleased:Add(self, self.OnBarReleased)
  if self.UnHover then
    self:BindToAnimationFinished(self.UnHover, {
      self,
      self.OnBarUnHoverFinished
    })
  end
end

function M:PlayBarAnim(Name)
  self.BarAnim = Name
  for _, Other in ipairs(BarAnims) do
    local Anim = self[Other]
    if Other ~= Name and Anim and self:IsAnimationPlaying(Anim) then
      self:StopAnimation(Anim)
    end
  end
  if self[Name] then
    self:PlayAnimation(self[Name])
  end
end

function M:OnBarHovered()
  if not self.bExpand and not UIUtils.IsMobileInput() then
    self:PlayBarAnim("Hover")
  end
end

function M:OnBarUnhovered()
  if not self.bExpand and not UIUtils.IsMobileInput() and (self.BarAnim == "Hover" or self.BarAnim == "Press") then
    self:PlayBarAnim("UnHover")
  end
end

function M:OnBarUnHoverFinished()
  if self.BarAnim == "UnHover" then
    self:PlayBarAnim("Normal")
  end
end

function M:OnBarPressed()
  if not self.bExpand then
    self:PlayBarAnim("Press")
  end
end

function M:OnBarReleased()
  local Bar = SeasonBagUI.Get(self, "Btn_Click")
  if not self.bExpand and (not IsValid(Bar) or not Bar:IsHovered()) then
    self:PlayBarAnim("Normal")
  end
end

function M:Reset()
  self:Fold()
  if self.BarAnim and self.BarAnim ~= "Normal" then
    self:PlayBarAnim("Normal")
  end
end

function M:Fold()
  local Qa = SeasonBagUI.Get(self, "Btn_Qa_Default")
  if IsValid(Qa) and Qa:IsMenuAnchorOpen() then
    Qa:CloseMenuAnchor()
  end
  local bFocused = self.FocusIndex ~= nil or self:HasFocusedDescendants()
  self.FocusIndex = nil
  self:SetExpand(false)
  if bFocused and self.Owner and self.Owner.FocusPopup then
    self.Owner:FocusPopup()
  end
end

function M:OnPopupKeyDown(InKeyEvent)
  if not self.bExpand then
    return false
  end
  local Key = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(Key)
  if not UE4.UKismetInputLibrary.Key_IsGamepadKey(Key) then
    if "Escape" ~= KeyName then
      return false
    end
    self:Fold()
  elseif KeyName == Const.GamepadDPadUp then
    self:FocusAt((self:FocusedIndex() or 0) - 1)
  elseif KeyName == Const.GamepadDPadDown then
    self:FocusAt((self:FocusedIndex() or 0) + 1)
  elseif KeyName == Const.GamepadFaceButtonDown then
    self:SelectFocused()
  elseif KeyName == Const.GamepadFaceButtonRight then
    local Qa = SeasonBagUI.Get(self, "Btn_Qa_Default")
    if IsValid(Qa) and Qa:IsMenuAnchorOpen() then
      Qa:CloseMenuAnchor()
      self:FocusAt(self:FocusedIndex() or 0)
    else
      self:Fold()
    end
  elseif KeyName == Const.GamepadLeftThumbstick then
    self:ToggleQa()
  end
  return true
end

function M:OnPopupKeyUp(InKeyEvent)
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InKeyEvent))
  if KeyName ~= Const.GamepadSpecialRight or not self.bHasSquads then
    return false
  end
  self:PlayDropdownClickSound()
  if self.bExpand then
    self:Fold()
  else
    self:SetExpand(true)
    self:FocusAt(0 == self.CurrentSquad and 0 or 1)
  end
  return true
end

function M:FocusAt(Index)
  local Armory, List = SeasonBagUI.Get(self, "Team_Armory"), SeasonBagUI.Get(self, "List_Default")
  local Count = IsValid(List) and List:GetNumItems() or 0
  self.FocusIndex = math.max(0, math.min(Index, Count))
  if self.FocusIndex > 0 then
    List:NavigateToIndex(self.FocusIndex - 1)
  elseif IsValid(Armory) then
    Armory:SetFocus()
  end
end

function M:FocusedIndex()
  local Armory, List = SeasonBagUI.Get(self, "Team_Armory"), SeasonBagUI.Get(self, "List_Default")
  if IsValid(Armory) and Armory:HasAnyUserFocus() then
    return 0
  end
  if IsValid(List) then
    for _, Entry in pairs(List:GetDisplayedEntryWidgets()) do
      local Index = Entry.Content and Entry:HasAnyUserFocus() and List:GetIndexForItem(Entry.Content) or -1
      if Index >= 0 then
        return Index + 1
      end
    end
  end
  return self.FocusIndex
end

function M:SelectFocused()
  local Index = self:FocusedIndex()
  if 0 == Index then
    local Armory = SeasonBagUI.Get(self, "Team_Armory")
    if IsValid(Armory) then
      Armory:OnMouseButtonUp()
    end
  elseif Index then
    local List = SeasonBagUI.Get(self, "List_Default")
    local Content = IsValid(List) and List:GetItemAt(Index - 1) or nil
    if Content then
      self:OnListItemSelected(Content)
    end
  end
end

function M:ToggleQa()
  local Qa = SeasonBagUI.Get(self, "Btn_Qa_Default")
  if not IsValid(Qa) then
    return
  end
  if Qa:IsMenuAnchorOpen() then
    Qa:CloseMenuAnchor()
    return
  end
  AudioManager(self):PlayUISound(self, "event:/ui/common/click_level_01", nil, nil)
  Qa:PlayAnimation(Qa.Click)
  Qa.Btn_Click:SetChecked(true)
  Qa:OpenMenuAnchor()
end

function M:RefreshQaKey(bQaOpen)
  local Key, Qa = SeasonBagUI.Get(self, "Key_Default"), SeasonBagUI.Get(self, "Btn_Qa_Default")
  if not IsValid(Key) then
    return
  end
  local bGamepad = UIUtils.UtilsGetCurrentInputType() == ECommonInputType.Gamepad
  if bGamepad and not self.bQaKeyReady then
    Key:CreateCommonKey({
      KeyInfoList = {
        {Type = "Img", ImgShortPath = "LS"}
      },
      bLongPress = false
    })
    self.bQaKeyReady = true
  end
  if nil == bQaOpen then
    bQaOpen = IsValid(Qa) and Qa:IsMenuAnchorOpen()
  end
  SeasonBagUI.Show(Key, bGamepad and not bQaOpen)
end

function M:OnQaOpenChanged(bIsOpen)
  self:RefreshQaKey(bIsOpen)
end

function M:OnListItemSelected(Content)
  if not Content or self.CurSelectContent == Content then
    return
  end
  local Info = Content.SquadInfo
  if not (Info and Info.CharId and Info.MeleeWeaponId) or not Info.RangedWeaponId then
    if Content.UI then
      Content.UI:ShowMissingComponentHint()
    end
    return
  end
  local Armory = SeasonBagUI.Get(self, "Team_Armory")
  if IsValid(Armory) then
    Armory.IsSelected = false
    Armory:PlayAnimation(Armory.Normal)
  end
  if self.CurSelectContent then
    self.CurSelectContent.IsSelected = false
    if self.CurSelectContent.UI then
      self.CurSelectContent.UI:SetIsSelected(false)
    end
  end
  self.CurSelectContent = Content
  Content.IsSelected = true
  if Content.UI then
    Content.UI:SetIsSelected(true)
  end
end

function M:UpdateCurrentDungeonSquad(Index)
  if 0 == Index and self.CurSelectContent then
    self.CurSelectContent.IsSelected = false
    if self.CurSelectContent.UI then
      self.CurSelectContent.UI:SetIsSelected(false)
    end
    self.CurSelectContent = nil
  end
  self.CurrentSquad = Index
  self:Fold()
  if self.Owner and self.Owner.OnSquadSelected then
    self.Owner:OnSquadSelected(Index)
  end
end

function M:UpdatKeyDisplay()
end

function M:OnGoToSystem()
end

return M
