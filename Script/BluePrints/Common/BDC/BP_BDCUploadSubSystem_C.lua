require("UnLua")
local M = Class()

function M:GetSceneNo_Lua()
  return WorldTravelSubsystem():GetCurrentSceneId()
end

function M:GetUploadBDCTrackStructCommonInfo_Lua(BonesId, MapId, Position)
  local PlayerCharacter = UGameplayStatics.GetPlayerCharacter(self, 0)
  if not PlayerCharacter then
    return false
  end
  if not PlayerCharacter.InfoForInit then
    return false
  end
  BonesId = PlayerCharacter.InfoForInit.RoleId
  MapId = WorldTravelSubsystem():GetCurrentSceneId()
  Position = PlayerCharacter:K2_GetActorLocation()
  return true
end

return M
