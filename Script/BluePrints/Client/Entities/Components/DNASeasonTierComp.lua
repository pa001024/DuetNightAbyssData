local Component = {}

function Component:DNASeasonTierSelect(Callback, SeasonId, TierId)
  Callback = Callback or function()
  end
  self:CallServer("DNASeasonTierSelect", Callback, SeasonId, TierId)
end

function Component:EnterWorld()
  self.__LastTierId = self.DNASeason and self.DNASeason.CurrentTierId
end

function Component:_OnPropChangeDNASeason(Keys)
  local NewTierId = self.DNASeason and self.DNASeason.CurrentTierId
  if type(NewTierId) ~= "number" then
    return
  end
  local OldTierId = self.__LastTierId
  self.__LastTierId = NewTierId
  if nil == OldTierId or OldTierId == NewTierId then
    return
  end
  EventManager:FireEvent(EventID.DNASeasonTierChanged, NewTierId, OldTierId)
end

return Component
