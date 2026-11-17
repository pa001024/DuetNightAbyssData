require("UnLua")
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Initialize(Initializer)
  self.Content = nil
  self.IconLoadResourceID = nil
  self.PendingIconPath = nil
  self.AppliedIconPath = nil
end

function M:Construct()
  if IsValid(self.Btn_Click) then
    self.Btn_Click.OnClicked:Add(self, self.OnClickOpenDialog)
  end
end

function M:Destruct()
  if IsValid(self.Btn_Click) then
    self.Btn_Click.OnClicked:Remove(self, self.OnClickOpenDialog)
  end
  if IsValid(self.Content) and self.Content.Entry == self then
    self.Content.Entry = nil
  end
  self.Content = nil
  self.IconLoadResourceID = nil
  self.PendingIconPath = nil
  self.AppliedIconPath = nil
end

function M:OnListItemObjectSet(Content)
  if IsValid(self.Content) and self.Content ~= Content and self.Content.Entry == self then
    self.Content.Entry = nil
  end
  self.Content = Content
  if Content then
    Content.Entry = self
  end
  self:Refresh()
end

function M:Refresh()
  if not self.Content then
    return
  end
  self:RefreshProgress(self.Content.Percent)
  self:RefreshDropBonusPercent(self.Content.DropBonusPercent)
  self:RefreshIcon(self.Content.SIcon)
end

function M:RefreshDropBonusPercent(DropBonusPercent)
  if not IsValid(self.Text_Num) then
    return
  end
  self.Text_Num:SetText(string.format("%.0f%%", DropBonusPercent or 0))
end

function M:RefreshProgress(Percent)
  if not IsValid(self.Progress) then
    return
  end
  local Material = self.Progress.GetDynamicMaterial and self.Progress:GetDynamicMaterial()
  if not Material then
    return
  end
  Material:SetScalarParameterValue("Percent", Percent or 0)
end

function M:RefreshIcon(IconPath)
  self.IconLoadResourceID = nil
  if not IconPath or "" == IconPath then
    self:ClearIcon()
    return
  end
  if not IsValid(self.Image_Buff) then
    return
  end
  if self.AppliedIconPath == IconPath then
    return
  end
  self.PendingIconPath = IconPath
  local Texture = UE.UResourceLibrary.FindObject(self, IconPath)
  if IsValid(Texture) then
    self:ApplyIcon(Texture)
    return
  end
  local Handle = UE.UResourceLibrary.LoadObjectAsyncWithId(self, IconPath, {
    self,
    M.OnIconLoadFinish
  })
  if Handle then
    self.IconLoadResourceID = Handle.ResourceID
    return
  end
  local SyncTexture = LoadObject(IconPath)
  if IsValid(SyncTexture) then
    self:ApplyIcon(SyncTexture)
  end
end

function M:ClearIcon()
  self.AppliedIconPath = nil
  self.PendingIconPath = nil
  self.IconLoadResourceID = nil
  if not IsValid(self.Image_Buff) then
    return
  end
  local Material = self.Image_Buff.GetDynamicMaterial and self.Image_Buff:GetDynamicMaterial()
  if Material then
    Material:SetTextureParameterValue("IconTex", nil)
  end
end

function M:ApplyIcon(Texture)
  if not IsValid(self.Image_Buff) then
    return
  end
  if not IsValid(Texture) then
    return
  end
  local Material = self.Image_Buff.GetDynamicMaterial and self.Image_Buff:GetDynamicMaterial()
  if Material then
    Material:SetTextureParameterValue("IconTex", Texture)
  else
    self.Image_Buff:SetBrushFromTexture(Texture)
  end
  self.AppliedIconPath = self.PendingIconPath
end

function M:OnIconLoadFinish(Object, ResourceID)
  if not IsValid(self) then
    return
  end
  if self.IconLoadResourceID ~= ResourceID then
    return
  end
  if not IsValid(Object) then
    return
  end
  if not IsValid(self.Image_Buff) then
    return
  end
  self:ApplyIcon(Object)
end

function M:OnClickOpenDialog()
  local OwnerWidget = self.Content and self.Content.OwnerWidget
  if not IsValid(OwnerWidget) or OwnerWidget.OpenBuffDialog then
  end
end

return M
