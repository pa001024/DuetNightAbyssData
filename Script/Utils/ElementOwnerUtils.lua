local ElementOwnerUtils = {}
ElementOwnerUtils.Elements = {
  Dark = "Dark",
  Water = "Water",
  Fire = "Fire",
  Thunder = "Thunder",
  Wind = "Wind",
  Light = "Light"
}

function ElementOwnerUtils.GetOwnerElement(Owner)
  if not Owner then
    return nil
  end
  local Ok, Value = pcall(function()
    return Owner:GetAttr("Attribute")
  end)
  if not Ok or type(Value) ~= "string" then
    return nil
  end
  return Value
end

function ElementOwnerUtils:IsElementOwner(Element, Owner)
  Owner = Owner or self and self.PassiveOwner
  if not self then
    return false
  end
  if self.bElementChecked then
    return self.bIsElementOwner
  end
  self.bElementChecked = true
  local Elem = ElementOwnerUtils.GetOwnerElement(Owner)
  self.bIsElementOwner = Elem == Element
  self.OwnerElement = Elem
  return self.bIsElementOwner
end

return ElementOwnerUtils
