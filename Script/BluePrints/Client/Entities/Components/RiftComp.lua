local Component = {}

function Component:SetRiftSquadView(bSquadView, Callback)
  self:CallServer("SetRiftSquadView", function(ErrCode)
    if Callback then
      Callback(ErrCode)
    end
  end, bSquadView)
end

function Component:GetRiftRankRecord(Callback)
  self.logger.info("GetRiftRankRecord")
  
  local function Cb(ErrCode, Ret)
    DebugPrint("GetRiftRankRecord", ErrorCode:Name(ErrCode))
    if Callback then
      Callback(ErrCode, Ret)
    end
  end
  
  self:CallServer("GetRiftRankRecord", Cb)
end

return Component
