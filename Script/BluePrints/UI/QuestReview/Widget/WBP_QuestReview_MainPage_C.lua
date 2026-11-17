require("UnLua")
local QuestReviewDataManager = require("BluePrints.Managers.QuestReviewDataManager")
local Widgets = require("BluePrints.UI.QuestReview.Widget.QuestReviewWidgets")
local TextKey = {
  ChapterLocked = "UI_QuestReview_02",
  TabTitle = "UI_QuestReview_09",
  Back = "UI_BACK",
  Switch = "UI_Controller_Switch",
  Go = "UI_Controller_Go"
}
local SUBPAGE_TREE = "QuestReviewTreePage"
local M = Class("BluePrints.UI.BP_EMUserWidget_C")

function M:Construct()
  self.List = Widgets.Find(self, "List")
  self.Main = Widgets.Find(self, "Main")
  self:BindToAnimationFinished(self.Out, {
    self,
    self.HideSelf
  })
  self.List.BP_OnEntryGenerated:Add(self, self.OnChapterEntryGenerated)
end

function M:Destruct()
  self:UnbindAllFromAnimationFinished(self.Out)
  self.List.BP_OnEntryGenerated:Remove(self, self.OnChapterEntryGenerated)
end

function M:Init(Chapters, QuestId)
  Chapters = Chapters or {}
  local LocatedQuestId = tonumber(QuestId) or QuestId
  local LocatedChapter = QuestReviewDataManager:FindChapterByQuestId(Chapters, LocatedQuestId)
  self:RefreshChapterList(Chapters)
  if LocatedChapter then
    self:SetCurChapter(LocatedChapter, LocatedQuestId)
  end
end

function M:SwitchIn()
  if self.CurChapter then
    self:ShowChapterTree()
    return
  end
  self:ShowChapterList()
end

function M:BindEventOnTabStyleRequested(Obj, Func)
  self.TabStyleRequestedObj = Obj
  self.TabStyleRequestedFunc = Func
end

function M:BindEventOnCloseRequested(Obj, Func)
  self.CloseRequestedObj = Obj
  self.CloseRequestedFunc = Func
end

function M:RestoreFocus()
  local Tree = self:GetCurChapterTree()
  if Tree then
    Tree:RestoreFocus()
    return
  end
  if not UIUtils.IsGamepadInput() then
    self.bIsFocusable = true
    self:SetFocus()
    return
  end
  self:SetFocusIndex(self.CurFocusIndex or 0)
end

function M:SwitchChapter(Chapter)
  local CurChapter = self.CurChapter
  if not Chapter or not CurChapter then
    return
  end
  if Chapter.QuestReviewId == CurChapter.QuestReviewId then
    return
  end
  self:SetCurChapter(Chapter)
end

function M:HandleKeyDown(MyGeometry, InKeyEvent)
  local Tree = self:GetCurChapterTree()
  if Tree then
    return Tree:HandleKeyDown(MyGeometry, InKeyEvent) == true
  end
  local InKey = UE4.UKismetInputLibrary.GetKey(InKeyEvent)
  local InKeyName = UE4.UFormulaFunctionLibrary.Key_GetFName(InKey)
  if UE4.UKismetInputLibrary.Key_IsGamepadKey(InKey) then
    if InKeyName ~= UIConst.GamePadKey.FaceButtonRight then
      return false
    end
  elseif "Escape" ~= InKeyName then
    return false
  end
  self:OnCloseRequested()
  return true
end

function M:HandleAnalogValueChanged(MyGeometry, InAnalogInputEvent)
  local Tree = self:GetCurChapterTree()
  if not Tree then
    return false
  end
  return Tree:HandleAnalogValueChanged(MyGeometry, InAnalogInputEvent) == true
end

function M:OnBack()
  local Tree = self:GetCurChapterTree()
  if not Tree then
    return false
  end
  return Tree:OnBack() == true
end

function M:OnCloseRequested()
  if not self.CloseRequestedFunc then
    return
  end
  self.CloseRequestedFunc(self.CloseRequestedObj)
end

function M:BP_GetDesiredFocusTarget()
  local Tree = self:GetCurChapterTree()
  if Tree then
    return Tree:BP_GetDesiredFocusTarget()
  end
  return self.List
end

function M:InitGamepadView()
  local Tree = self:GetCurChapterTree()
  if Tree then
    Tree:InitGamepadView()
    return
  end
  self:SetFocusIndex(self.CurFocusIndex or 0)
end

function M:InitKeyboardView()
  local Tree = self:GetCurChapterTree()
  if Tree then
    Tree:InitKeyboardView()
    return
  end
  self.bIsFocusable = true
  self:SetFocus()
end

function M:OpenChapter(Chapter, QuestId)
  if not self:SetCurChapter(Chapter, QuestId) then
    return false
  end
  self:ShowChapterTree()
  return true
end

function M:SetCurChapter(Chapter, QuestId)
  if not Chapter then
    return false
  end
  if 0 == #(Chapter.Chains or {}) then
    UIManager(self):ShowUITip(UIConst.Tip_CommonToast, GText(TextKey.ChapterLocked), 2)
    return false
  end
  local Tree = self:MountTreePage()
  self.CurChapter = Chapter
  Tree:Init(Chapter, QuestId)
  self:LocateToLocatedChapter(Chapter)
  return true
end

function M:GetCurChapterTree()
  if not self.CurChapter then
    return nil
  end
  local Tree = self.TreePageWidget
  return IsValid(Tree) and Tree or nil
end

function M:MountTreePage()
  if IsValid(self.TreePageWidget) then
    return self.TreePageWidget
  end
  local Host = self.WidgetTree.RootWidget
  local Tree = UIManager(self):_CreateWidgetNew(SUBPAGE_TREE)
  local Slot = Host:AddChildToCanvas(Tree)
  local Anchors = UE4.FAnchors()
  Anchors.Minimum = UE4.FVector2D(0, 0)
  Anchors.Maximum = UE4.FVector2D(1, 1)
  Slot:SetAnchors(Anchors)
  Slot:SetOffsets(UE4.FMargin(0, 0, 0, 0))
  Slot:SetZOrder(1)
  Tree:SetVisibility(UIConst.VisibilityOp.Collapsed)
  Tree:BindEventOnBack(self, self.OnTreeBack)
  Tree:BindEventOnTabStyleRequested(self, self.NotifyTabStyleRequested)
  self.TreePageWidget = Tree
  return Tree
end

function M:ShowChapterTree()
  local Tree = self:GetCurChapterTree()
  if not IsValid(Tree) then
    return
  end
  self:StopAnimation(self.In)
  self:PlayAnimation(self.Out)
  Tree:SwitchIn()
  Tree:ApplyFocusNode()
end

function M:ShowChapterList()
  self.CurChapter = nil
  self:StopAnimation(self.Out)
  self:SetListVisible(true)
  self:PlayAnimation(self.In)
  self.List:RequestPlayEntriesAnim()
  self:NotifyTabStyleRequested()
end

function M:OnTreeBack()
  local Tree = self.TreePageWidget
  if IsValid(Tree) then
    Tree:SwitchOut()
  end
  self:ShowChapterList()
end

function M:NotifyTabStyleRequested(TreeStyle)
  local Func = self.TabStyleRequestedFunc
  if not Func then
    return
  end
  local Chapter = self.CurChapter
  local Tabs = {}
  local List = self.List
  if Chapter and List then
    for Index = 0, List:GetNumItems() - 1 do
      local Content = List:GetItemAt(Index)
      local Data = Content and Content.ChapterData
      if Data then
        local NameText = Data.NameText
        table.insert(Tabs, {
          Text = NameText and "" ~= NameText and GText(NameText) or "",
          TabId = Data.QuestReviewId,
          QuestReviewId = Data.QuestReviewId,
          Chapter = Data
        })
      end
    end
  end
  local Style = {
    TitleName = GText(TextKey.TabTitle),
    LeftKey = "Q",
    RightKey = "E",
    Tabs = Tabs,
    DynamicNode = {"Back", "BottomKey"},
    StyleName = "Text",
    SelectedTabId = Chapter and Chapter.QuestReviewId or nil
  }
  for Field, Value in pairs(TreeStyle or {}) do
    Style[Field] = Value
  end
  if not Style.BottomKeyInfo then
    Style.BottomKeyInfo = {
      {
        KeyInfoList = {
          {
            Type = "Text",
            Text = "Esc",
            ClickCallback = self.OnCloseRequested,
            Owner = self
          }
        },
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = UIConst.GamePadImgKey.FaceButtonRight,
            Owner = self
          }
        },
        Desc = GText(TextKey.Back)
      },
      {
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = UIConst.GamePadImgKey.LeftThumbNormal,
            Owner = self
          }
        },
        Desc = GText(TextKey.Switch)
      },
      {
        GamePadInfoList = {
          {
            Type = "Img",
            ImgShortPath = UIConst.GamePadImgKey.FaceButtonBottom,
            Owner = self
          }
        },
        Desc = GText(TextKey.Go)
      }
    }
  end
  Func(self.TabStyleRequestedObj, Style)
end

function M:RefreshChapterList(Chapters)
  self.CurFocusIndex = 0
  self.List:ClearListItems()
  for _, Chapter in ipairs(Chapters) do
    local Content = NewObject(UIUtils.GetCommonItemContentClass())
    Content.ChapterData = Chapter
    self.List:AddItem(Content)
  end
end

function M:LocateToLocatedChapter(Chapter)
  local List = self.List
  if not Chapter or not List then
    return
  end
  for Index = 0, List:GetNumItems() - 1 do
    local Content = List:GetItemAt(Index)
    if Content and Content.ChapterData == Chapter then
      self.CurFocusIndex = Index
      List:ScrollIndexIntoView(Index)
      List:SetSelectedIndex(Index)
      return
    end
  end
end

function M:SetFocusIndex(Index)
  local List = self.List
  if not List then
    return
  end
  self.CurFocusIndex = Index
  List:SetFocusWithIndex(Index)
end

function M:OnChapterEntryGenerated(Entry)
  if not IsValid(Entry) then
    return
  end
  Entry:BindEventOnClicked(self, self.OpenChapter)
end

function M:SetListVisible(bVisible)
  self.Main:SetVisibility(bVisible and UIConst.VisibilityOp.SelfHitTestInvisible or UIConst.VisibilityOp.Collapsed)
end

function M:HideSelf()
  if self:IsAnimationPlaying(self.In) then
    return
  end
  self:SetListVisible(false)
end

return M
