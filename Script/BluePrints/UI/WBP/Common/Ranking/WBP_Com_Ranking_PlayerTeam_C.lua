require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")
local PlayerSlotNames = {
  "Player_1",
  "Player_2",
  "Player_3",
  "Player_4"
}
local EmptySlotNames = {
  "Empty_1",
  "Empty_2",
  "Empty_3",
  "Empty_4"
}

function M:Init(Data)
  Data = Data or {}
  local Members = Data.Members or {}
  self._OnCheckClicked = Data.OnCheckClicked
  local HasAny = false
  for Index = 1, #PlayerSlotNames do
    local Member = Members[Index]
    if Member then
      HasAny = true
    end
    local Slot = self[PlayerSlotNames[Index]]
    if Slot then
      if Member then
        if Slot.Init then
          Slot:Init(Member)
        end
      elseif Slot.InitEmpty then
        Slot:InitEmpty(self[EmptySlotNames[Index]])
      elseif Slot.Init then
        Slot:Init(nil)
      end
    end
  end
  if self.WS_Type then
    self.WS_Type:SetActiveWidgetIndex(HasAny and 0 or 1)
  end
  if self.Btn_Check then
    if self.Btn_Check.UnBindEventOnClickedByObj then
      self.Btn_Check:UnBindEventOnClickedByObj(self)
    end
    if HasAny and Data.OnCheckClicked and self.Btn_Check.BindEventOnClicked then
      self.Btn_Check:BindEventOnClicked(self, self.OnBtnCheckClicked)
      self.Btn_Check:SetVisibility(UIConst.VisibilityOp.Visible)
    else
      self.Btn_Check:SetVisibility(UIConst.VisibilityOp.Collapsed)
    end
  end
end

function M:OnBtnCheckClicked()
  if self._OnCheckClicked then
    self._OnCheckClicked()
  end
end

function M:Destruct()
  if self.Btn_Check and self.Btn_Check.UnBindEventOnClickedByObj then
    self.Btn_Check:UnBindEventOnClickedByObj(self)
  end
  self._OnCheckClicked = nil
end

return M
