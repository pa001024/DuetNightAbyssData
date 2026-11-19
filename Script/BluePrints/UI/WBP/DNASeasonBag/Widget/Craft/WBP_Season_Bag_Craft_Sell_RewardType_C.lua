require("UnLua")
local SeasonBagController = require("BluePrints.UI.WBP.DNASeasonBag.Controller.DNASeasonBagController")
local SeasonBagCommon = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagCommon")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Initialize(Initializer)
  self.OwnerPanel, self.Mode, self.bSelected, self.Index = nil, nil, nil, nil
end

function M:Init(OwnerPanel, Mode)
  self.OwnerPanel, self.Mode = OwnerPanel, Mode
  local bBreakdown = Mode == SeasonBagCommon.RecycleMode.Breakdown
  local TypeKey = bBreakdown and "UI_EquipCraft_RecycleDecompose" or "UI_EquipCraft_RecycleSell"
  local DescKey = bBreakdown and "UI_EquipCraft_RecycleGainMaterial" or "UI_EquipCraft_RecycleGainResource"
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Type"), GText(TypeKey))
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Desc"), GText(DescKey))
  self.Index = bBreakdown and 1 or 0
  local Switcher = SeasonBagUI.Get(self, "WS_Reward")
  if IsValid(Switcher) and Switcher.SetActiveWidgetIndex then
    Switcher:SetActiveWidgetIndex(self.Index)
  end
end

function M:Refresh(View, State)
  local bSelected = State.RecycleMode == self.Mode
  if self.bSelected ~= bSelected then
    self:StopAllAnimations()
    self:PlayAnimation(bSelected and self.Click or self.Normal)
    self.bSelected = bSelected
  end
  if self.Mode == SeasonBagCommon.RecycleMode.Breakdown then
    local List = SeasonBagUI.Get(self, "List_Reward")
    if IsValid(List) then
      local bSameItems = List:GetNumItems() == #View.Rewards
      for Index, Reward in ipairs(View.Rewards) do
        local Content = List:GetItemAt(Index - 1)
        if not Content or Content.Id ~= Reward.ItemId or Content.Icon ~= Reward.Icon then
          bSameItems = false
          break
        end
      end
      if bSameItems then
        for Index, Reward in ipairs(View.Rewards) do
          local Content = List:GetItemAt(Index - 1)
          if Content.Count ~= Reward.Count then
            Content.Count = Reward.Count
            local Widget = Content.SelfWidget
            if IsValid(Widget) and Widget.Content == Content then
              Widget.Count = Reward.Count
              Widget:SetCount(Reward.Count)
            end
          end
        end
        return
      end
      List:ClearListItems()
      for _, Reward in ipairs(View.Rewards) do
        List:AddItem(SeasonBagUI.ResourceContent(Reward.ItemId, {
          Icon = Reward.Icon,
          NameKey = Reward.NameKey,
          Rarity = Reward.Rarity,
          Count = Reward.Count,
          IsShowDetails = true,
          BagTipsType = self.OwnerPanel and self.OwnerPanel.BagTipsType or nil,
          ParentWidget = self.OwnerPanel
        }))
      end
    end
    return
  end
  local SellReward = View.SellReward
  local Icon = SeasonBagUI.Get(self, "Com_Icon")
  if SellReward and IsValid(Icon) and Icon.Init and self.SellIcon ~= SellReward.Icon then
    Icon:Init({
      Icon = SellReward.Icon
    })
    self.SellIcon = SellReward.Icon
  end
  SeasonBagUI.Show(Icon, nil ~= SellReward)
  SeasonBagUI.SetText(SeasonBagUI.Get(self, "Text_Num"), SellReward and SellReward.Count or "")
end

function M:OnMouseButtonUp(Geometry, Event)
  local MouseButton = UE4.UKismetInputLibrary.PointerEvent_GetEffectingButton(Event)
  if MouseButton.KeyName ~= "LeftMouseButton" then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local OwnerPanel = self.OwnerPanel
  if not OwnerPanel or not OwnerPanel.SetRecycleMode then
    return UE4.UWidgetBlueprintLibrary.Unhandled()
  end
  local Ok, Reason = OwnerPanel:SetRecycleMode(self.Mode)
  local BagView = OwnerPanel.OwnerPanel
  if BagView and BagView.ReportRequestResult then
    BagView:ReportRequestResult(Ok, Reason)
  end
  return UE4.UWidgetBlueprintLibrary.Handled()
end

function M:Destruct()
  self.OwnerPanel, self.Mode, self.bSelected, self.Index = nil, nil, nil, nil
end

return M
