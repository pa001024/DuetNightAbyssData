require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local BuffSwitchUpgrade = 0
local BuffSwitchCheck = 1

function M:Initialize(Initializer)
  self.OwnerWidget = nil
end

function M:Construct()
  if IsValid(self.Text_Title) then
    self.Text_Title:SetText(GText("UI_DNASeasonQuest_BuffTitle"))
  end
  self:BindBuffButton(self.Btn_UpGrade, "UI_DNASeasonQuest_BuffUpgrade")
  self:BindBuffButton(self.Btn_Check, "UI_DNASeasonQuest_BuffDetails")
end

function M:Destruct()
  self:UnbindBuffButton(self.Btn_UpGrade)
  self:UnbindBuffButton(self.Btn_Check)
  self.OwnerWidget = nil
end

function M:Refresh(BuffData)
  if not BuffData then
    return
  end
  self.OwnerWidget = BuffData.OwnerWidget
  local bEventOpen = BuffData.IsEventOpen == true
  local bAllMax = self:IsAllBuffMax(BuffData.BuffList)
  if IsValid(self.WS_Btn) then
    self.WS_Btn:SetActiveWidgetIndex(bAllMax and BuffSwitchCheck or BuffSwitchUpgrade)
  end
  self:ApplyBuffButton(self.Btn_UpGrade, bEventOpen, true == BuffData.CanUpgrade, "UI_DNASeasonQuest_BuffUpgrade")
  self:ApplyBuffButton(self.Btn_Check, bEventOpen, false, "UI_DNASeasonQuest_BuffDetails")
  if not IsValid(self.List_Buff) then
    return
  end
  local BuffList = BuffData.BuffList or {}
  local ListItems = self.List_Buff.GetListItems and self.List_Buff:GetListItems() or nil
  local CurrentContents = ListItems and ListItems.ToTable and ListItems:ToTable() or nil
  local ContentByBuffType
  if CurrentContents and #BuffList > 0 and #CurrentContents == #BuffList then
    ContentByBuffType = {}
    for _, Content in ipairs(CurrentContents) do
      if Content and Content.BuffType then
        ContentByBuffType[Content.BuffType] = Content
      end
    end
    for _, BuffItem in ipairs(BuffList) do
      if not BuffItem.BuffType or not ContentByBuffType[BuffItem.BuffType] then
        ContentByBuffType = nil
        break
      end
    end
  end
  if ContentByBuffType then
    for _, BuffItem in ipairs(BuffList) do
      local Content = ContentByBuffType[BuffItem.BuffType]
      Content.Level = BuffItem.Level
      Content.MaxLevel = BuffItem.MaxLevel
      Content.Percent = BuffItem.Percent
      Content.DropBonusPercent = BuffItem.DropBonusPercent
      Content.SIcon = BuffItem.SIcon
      Content.Icon = BuffItem.Icon
      Content.BuffDes = BuffItem.BuffDes
      Content.OwnerWidget = BuffData.OwnerWidget
      local Entry = Content.Entry
      if IsValid(Entry) and Entry.Content == Content and Entry.Refresh then
        Entry:Refresh()
      end
    end
  else
    self.List_Buff:ClearListItems()
    for _, BuffItem in ipairs(BuffList) do
      local Content = NewObject(UIUtils.GetCommonItemContentClass())
      Content.BuffType = BuffItem.BuffType
      Content.Level = BuffItem.Level
      Content.MaxLevel = BuffItem.MaxLevel
      Content.Percent = BuffItem.Percent
      Content.DropBonusPercent = BuffItem.DropBonusPercent
      Content.SIcon = BuffItem.SIcon
      Content.Icon = BuffItem.Icon
      Content.BuffDes = BuffItem.BuffDes
      Content.OwnerWidget = BuffData.OwnerWidget
      self.List_Buff:AddItem(Content)
    end
  end
end

function M:BindBuffButton(Button, TextMapId)
  if not IsValid(Button) then
    return
  end
  if Button.BindSingleEventOnClicked then
    Button:BindSingleEventOnClicked(self, self.OnClickOpenDialog)
  elseif Button.BindEventOnClicked then
    Button:BindEventOnClicked(self, self.OnClickOpenDialog)
  end
  if Button.SetGamePadImg then
    Button:SetGamePadImg(UIConst.GamePadImgKey.FaceButtonLeft)
  end
  self:SetBuffButtonText(Button, TextMapId)
end

function M:UnbindBuffButton(Button)
  if IsValid(Button) and Button.UnBindEventOnClicked then
    Button:UnBindEventOnClicked(self, self.OnClickOpenDialog)
  end
end

function M:SetBuffButtonText(Button, TextMapId)
  if not IsValid(Button) or not TextMapId then
    return
  end
  if Button.SetText then
    Button:SetText(GText(TextMapId))
  elseif IsValid(Button.Text_Button) then
    Button.Text_Button:SetText(GText(TextMapId))
  end
end

function M:ApplyBuffButton(Button, bEventOpen, bShowReddot, TextMapId)
  if not IsValid(Button) then
    return
  end
  self:SetBuffButtonText(Button, TextMapId)
  if Button.ForbidBtn then
    Button:ForbidBtn(true ~= bEventOpen)
  end
  if Button.EMShowReddot then
    Button:EMShowReddot(true == bShowReddot, EReddotType.Normal)
  end
end

function M:IsAllBuffMax(BuffList)
  if not BuffList or 0 == #BuffList then
    return false
  end
  for _, BuffItem in ipairs(BuffList) do
    local MaxLevel = BuffItem.MaxLevel or 0
    local Level = BuffItem.Level or 0
    if MaxLevel <= 0 or MaxLevel > Level then
      return false
    end
  end
  return true
end

function M:OnClickOpenDialog()
  local OwnerWidget = self.OwnerWidget
  if IsValid(OwnerWidget) and OwnerWidget.OpenBuffDialog then
    OwnerWidget:OpenBuffDialog()
  end
end

return M
