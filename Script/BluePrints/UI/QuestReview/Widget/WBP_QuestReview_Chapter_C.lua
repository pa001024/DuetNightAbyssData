require("UnLua")
local UIUtils = require("Utils.UIUtils")
local Widgets = require("BluePrints.UI.QuestReview.Widget.QuestReviewWidgets")
local MAT_CHAPTER_ICON = "/Game/UI/WBP/Common/VX/QuestReview/MI_QuestReview_Chapter_Icon.MI_QuestReview_Chapter_Icon"
local STAR_DIM_OPACITY = 0.3
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Construct()
  self.Star = Widgets.Find(self, "Star")
  self.Light_Select = Widgets.Find(self, "Light_Select")
  self.Icon_Chapter = Widgets.Find(self, "Icon_Chapter")
  self.Image_Chapter = Widgets.Find(self, "Image_Chapter")
  self.Content = nil
  self.OwningList = nil
  self.ChapterData = nil
  self.bSelected = false
  self.ClickedObj = nil
  self.ClickedFunc = nil
end

function M:Destruct()
  self:UnbindOwningListEvents()
  self:UnbindEventOnClicked()
  self.Content = nil
  self.ChapterData = nil
  self.bSelected = false
end

function M:OnListItemObjectSet(Content)
  self.Content = Content
  self.ChapterData = Content and Content.ChapterData or nil
  self.bIsFocusable = true
  self:BindOwningListEvents()
  self:RefreshChapterInfo()
  self:SetSelected(self:IsSelectedInList(Content))
end

function M:BP_OnItemSelectionChanged(bIsSelected)
  self:SetSelected(bIsSelected)
end

function M:OnKeyDown(MyGeometry, InKeyEvent)
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local KeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if "Gamepad_FaceButton_Bottom" == KeyName then
    self:OnClick()
    return UE4.UWidgetBlueprintLibrary.Handled()
  end
  return UIUtils.Unhandled
end

function M:BindEventOnClicked(Obj, Func)
  self.ClickedObj = Obj
  self.ClickedFunc = Func
end

function M:UnbindEventOnClicked()
  self.ClickedObj = nil
  self.ClickedFunc = nil
end

function M:SetSelected(bSelected)
  self.bSelected = true == bSelected
  self:SetWidgetVisible(self.Light_Select, self.bSelected)
  self.Star:SetRenderOpacity(self.bSelected and 1 or STAR_DIM_OPACITY)
end

function M:RefreshChapterInfo()
  local Data = self.ChapterData or {}
  self.Text_Name:SetText(Data.NameText and GText(Data.NameText) or "")
  self.Text_Desc:SetText(Data.DescText and GText(Data.DescText) or "")
  local Icon = Data.IconPath and LoadObject(Data.IconPath)
  if Icon then
    local IconMaterial = Icon:IsA(UE4.UTexture) and LoadObject(MAT_CHAPTER_ICON)
    local IconMI = IconMaterial and UE4.UKismetMaterialLibrary.CreateDynamicMaterialInstance(self, IconMaterial, "None")
    if IconMI then
      IconMI:SetTextureParameterValue("Text", Icon)
      self.Icon_Chapter:SetBrushFromMaterial(IconMI)
    else
      self.Icon_Chapter:SetBrushResourceObject(Icon)
    end
  else
    self.Icon_Chapter:SetBrushResourceObject(nil)
  end
  local Background = Data.BackgroundPath and LoadObject(Data.BackgroundPath)
  self.Image_Chapter:SetBrushResourceObject(Background)
  self.Text_Now:SetText(Data.FinishedTrueEndChainCount and tostring(Data.FinishedTrueEndChainCount) or "")
  self.Text_Total:SetText(Data.TotalChainCount and tostring(Data.TotalChainCount) or "")
end

function M:OnClick()
  self:PlayAnimation(self.Click)
  local ChapterData = self.ChapterData
  if not ChapterData then
    return
  end
  if self.ClickedFunc then
    self.ClickedFunc(self.ClickedObj, ChapterData)
  end
end

function M:OnHover()
  self:PlayAnimation(self.Hover)
end

function M:OnUnhover()
  self:StopAllAnimations()
  self:PlayAnimation(self.Unhover)
end

function M:IsSelectedInList(Content)
  local OwningList = self.OwningList
  if not OwningList then
    return false
  end
  return OwningList:BP_GetSelectedItem() == Content
end

function M:SetWidgetVisible(Widget, bVisible)
  if Widget then
    Widget:SetVisibility(bVisible and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
  end
end

function M:BindOwningListEvents()
  local OwningList = UE4.UUserListEntryLibrary.GetOwningListView(self)
  self.OwningList = OwningList
  if not OwningList then
    return
  end
  OwningList.BP_OnItemClicked:Remove(self, self.OnOwningListItemClicked)
  OwningList.BP_OnItemClicked:Add(self, self.OnOwningListItemClicked)
  OwningList.BP_OnItemIsHoveredChanged:Remove(self, self.OnOwningListItemHoveredChanged)
  OwningList.BP_OnItemIsHoveredChanged:Add(self, self.OnOwningListItemHoveredChanged)
end

function M:UnbindOwningListEvents()
  if not self.OwningList then
    return
  end
  self.OwningList.BP_OnItemClicked:Remove(self, self.OnOwningListItemClicked)
  self.OwningList.BP_OnItemIsHoveredChanged:Remove(self, self.OnOwningListItemHoveredChanged)
  self.OwningList = nil
end

function M:OnOwningListItemClicked(Item)
  if Item ~= self.Content then
    return
  end
  self:OnClick()
end

function M:OnOwningListItemHoveredChanged(Item, bIsHovered)
  if Item ~= self.Content then
    return
  end
  if bIsHovered then
    self:OnHover()
  else
    self:OnUnhover()
  end
end

return M
