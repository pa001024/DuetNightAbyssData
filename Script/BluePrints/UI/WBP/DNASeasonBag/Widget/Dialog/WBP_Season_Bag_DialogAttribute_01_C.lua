require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local ipairs = _ENV.ipairs
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Init(View)
  local List = SeasonBagUI.Get(self, "List_Attribute")
  if not IsValid(List) then
    return
  end
  SeasonBagUI.Show(List, true, true)
  List.BP_OnItemClicked:Remove(self, self.OnAttributeClicked)
  List.BP_OnItemClicked:Add(self, self.OnAttributeClicked)
  List:ClearListItems()
  local Attributes = View.EquipmentAttributes or {}
  for _, Attribute in ipairs(Attributes) do
    List:AddItem(SeasonBagUI.Content({Attribute = Attribute}))
  end
  SeasonBagUI.RequestAttributeEmptyFill(self, #Attributes)
end

function M:CreateAttributeEmptyContent()
  return SeasonBagUI.CreateEmptyAttributeContent()
end

function M:OnAttributeClicked(Content)
  local Attribute = Content and Content.Attribute
  if not (Attribute and Attribute.Desc) or Attribute.Desc == "" then
    return
  end
  UIManager(self):ShowCommonPopupUI(100043, {
    Text03_ListView = {
      {
        Title = Attribute.Name,
        Text = Attribute.Desc,
        bShowLine = false
      }
    },
    DontFocusParentWidget = true
  }, self)
end

function M:Destruct()
  local List = SeasonBagUI.Get(self, "List_Attribute")
  if IsValid(List) then
    List.BP_OnItemClicked:Remove(self, self.OnAttributeClicked)
    if List.OnCreateEmptyContent then
      List.OnCreateEmptyContent:Unbind()
    end
  end
end

function M:ScrollByGamepad(InAnalogInputEvent)
  SeasonBagUI.ScrollListByStick(SeasonBagUI.Get(self, "List_Attribute"), InAnalogInputEvent)
end

return M
