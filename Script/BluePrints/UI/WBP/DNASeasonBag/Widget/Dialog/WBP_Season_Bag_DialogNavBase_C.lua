require("UnLua")
local SeasonBagUI = require("BluePrints.UI.WBP.DNASeasonBag.Common.DNASeasonBagUI")
local M = Class("BluePrints.UI.WBP.DNASeasonBag.Widget.Dialog.WBP_Season_Bag_DialogBase_C")
local PanelOpenSoundEvent = "event:/ui/common/sub_panel_expand"
local PanelOpenSoundKey = "SeasonBagSubPanel"

function M:Initialize(Initializer)
  M.Super.Initialize(self, Initializer)
  self.bEntryFocused, self.DetailShortcutIndex = false, nil
  self.bAccessFocused, self.bAccessJumpHandled = false, false
  self.bPanelOpenSoundPlaying = false
end

function M:InitContent(Params, PopupData, Owner)
  self:ShowDetailShortcut(false)
  self.bEntryFocused, self.DetailShortcutIndex = false, nil
  self.bAccessFocused, self.bAccessJumpHandled = false, false
  M.Super.InitContent(self, Params, PopupData, Owner)
  self:PlayPanelOpenSound()
end

function M:PlayPanelOpenSound()
  AudioManager(self):PlayUISound(self, PanelOpenSoundEvent, PanelOpenSoundKey, nil)
  self.bPanelOpenSoundPlaying = true
end

function M:StopPanelOpenSound()
  if not self.bPanelOpenSoundPlaying then
    return
  end
  self.bPanelOpenSoundPlaying = false
  AudioManager(self):SetEventSoundParam(self, PanelOpenSoundKey, {ToEnd = 1})
end

function M:MoveNav(Direction)
end

function M:RefreshGamepadHints()
end

function M:GetCursorEntry()
  return nil
end

function M:IsCursorDetailsAccessFocused()
  local Entry = self:GetCursorEntry()
  local Anchor = Entry and Entry.DetailsAnchor
  local Details = Anchor and Anchor.CommonItemDetails
  return IsValid(Details) and Details.bFocusItem == true
end

function M:OpenCursorDetails()
  local Entry = self:GetCursorEntry()
  if Entry and not Entry:IsDetailsOpen() then
    Entry:OpenDetails()
  end
end

function M:CloseOpenDetails()
  return false
end

function M:HandleDialogKey(Event)
  return nil
end

function M:SyncAccessFocus(bFocused)
  self.bAccessFocused = true == bFocused
  if bFocused then
    self.bAccessJumpHandled = false
  end
  self:RefreshGamepadHints()
end

function M:HandleAccessJump()
  return false
end

function M:SetEntryFocused(bFocused)
  self.bEntryFocused = true == bFocused
  self:RefreshGamepadHints()
end

function M:ShowDetailShortcut(bShow)
  if not bShow then
    self:HideGamepadShortcut(self.DetailShortcutIndex)
    return
  end
  if self.DetailShortcutIndex then
    self:ShowGamepadShortcut(self.DetailShortcutIndex)
    return
  end
  self.DetailShortcutIndex = self:ShowGamepadShortcutBtn({
    KeyInfoList = {
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.FaceButtonBottom
      },
      {
        Type = "Img",
        ImgShortPath = UIConst.GamePadImgKey.LeftThumb
      }
    },
    Type = "Or",
    bIsSubKeyDesc = true,
    Desc = GText("UI_Controller_CheckDetails")
  })
end

function M:HandleDialogPreviewKey(Event)
  local PreviewKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  local Keys = UIConst.GamePadKey
  local bAccessFocused = self:IsCursorDetailsAccessFocused()
  if bAccessFocused ~= self.bAccessFocused then
    self:SyncAccessFocus(bAccessFocused)
  end
  if bAccessFocused then
    if PreviewKeyName == Keys.LeftThumb then
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    if PreviewKeyName == Keys.FaceButtonBottom then
      if not self.bAccessJumpHandled and not SeasonBagUI.IsRepeatKey(Event) and self:HandleAccessJump() then
        self.bAccessJumpHandled = true
      end
      return UE4.UWidgetBlueprintLibrary.Handled()
    end
    return nil
  end
  local Direction = SeasonBagUI.DPadDirection(Event)
  if not Direction then
    return self:HandleDialogKey(Event)
  end
  self:MoveNav(Direction)
  return UE4.UWidgetBlueprintLibrary.Handled()
end

function M:HandleDialogAnalog(Event)
  local Key = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(Event))
  local Keys = UIConst.GamePadKey
  if Key ~= Keys.LeftAnalogX and Key ~= Keys.LeftAnalogY then
    return false
  end
  local Direction = SeasonBagUI.AnalogNavDirection(Event)
  if Direction then
    self:MoveNav(Direction)
  end
  return true
end

function M:OnContentPreviewKeyDown(MyGeometry, InKeyEvent)
  return self:HandleDialogPreviewKey(InKeyEvent) ~= nil
end

function M:OnContentAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  if self:IsCursorDetailsAccessFocused() then
    return
  end
  self:HandleDialogAnalog(InAnalogInputEvent)
end

function M:OnContentKeyDown(MyGeometry, InKeyEvent)
  if self:IsCursorDetailsAccessFocused() then
    return false
  end
  local Name = UE4.UFormulaFunctionLibrary.Key_GetFName(UE4.UKismetInputLibrary.GetKey(InKeyEvent))
  if "Escape" ~= Name and Name ~= UIConst.GamePadKey.FaceButtonRight then
    return false
  end
  return self:CloseOpenDetails()
end

function M:Destruct()
  self:StopPanelOpenSound()
  self:ShowDetailShortcut(false)
  self.bEntryFocused, self.DetailShortcutIndex = nil, nil
  self.bAccessFocused, self.bAccessJumpHandled = nil, nil
  M.Super.Destruct(self)
end

return M
