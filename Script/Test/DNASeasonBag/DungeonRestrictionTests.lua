package.path = "Content/Script/?.lua;" .. package.path
package.loaded.UnLua = true
local Avatar, GameState, OpenViewStub
local Base = {}

function Base:Init()
  self.bInited = true
end

function Base:Destory()
  self.bInited = false
end

function Base:GetAvatar()
  return Avatar
end

function Base:NotifyEvent()
end

function Base:OpenView(...)
  return OpenViewStub(...)
end

package.loaded["BluePrints.Common.MVC.Controller"] = Base
package.loaded["BluePrints.UI.BP_UIState_C"] = {}
package.loaded["BluePrints.UI.BP_EMUserWidget_C"] = {}

function Class(Parent)
  local Super = Parent and require(Parent) or {}
  return setmetatable({Super = Super}, {__index = Super})
end

function AssembleComponents(Target)
  for _, Name in ipairs(Target._components or {}) do
    for Key, Value in pairs(require(Name)) do
      Target[Key] = Value
    end
  end
end

function IsValid(Value)
  return type(Value) == "table"
end

function DebugPrint()
end

function GText(Key)
  return Key
end

GWorld = {
  GameInstance = {},
  GetAvatar = function()
    return Avatar
  end
}
UE4 = {
  UGameplayStatics = {
    GetGameState = function()
      return GameState
    end
  }
}
EventManager = {
  AddEvent = function()
  end,
  RemoveEvent = function()
  end
}
EventID = {OnResourcesChanged = "resources", DNASeasonBagControllerEvent = "bag"}
ErrorCode = {RET_SUCCESS = 0, RET_DNASEASON_ITEM_CRAFT_NOT_ALLOWED = 123}
local Prefix = "BluePrints.UI.WBP.DNASeasonBag."
local Common = require(Prefix .. "Common.DNASeasonBagCommon")
local Types = Common.ContainerType
local Const = require("CommonConst")
local DataUtils = require("Utils.DataUtils")
local SlotByUid = {
  bag = {
    ItemUid = "bag",
    ContainerType = Types.Bag,
    PageIndex = 1,
    SlotIndex = 1,
    bEquip = true,
    bReady = true,
    bResolved = true,
    Rarity = 1,
    EquipBaseScore = 10
  },
  stash = {
    ItemUid = "stash",
    ContainerType = Types.Stash,
    PageIndex = 1,
    SlotIndex = 1,
    bEquip = true,
    bReady = true,
    bResolved = true,
    Rarity = 1,
    EquipBaseScore = 10
  }
}
local Model = {}

function Model:IsReady()
  return true
end

function Model:FindSelection(Uid)
  return SlotByUid[Uid]
end

function Model:IsSelectionValid(Info)
  return Info and SlotByUid[Info.ItemUid] ~= nil
end

function Model:GetPage(Container, Index)
  if not Index then
    return nil
  end
  return {
    PageIndex = Index,
    bUnlocked = true,
    Capacity = 30
  }
end

function Model:GetPages(Container)
  return {
    self:GetPage(Container, 1)
  }
end

function Model:GetSlot(Container, Page, Index)
  if 1 == Index then
    return Container == Types.Bag and SlotByUid.bag or SlotByUid.stash
  end
  return {
    bReady = true,
    bResolved = true,
    bEmpty = true
  }
end

function Model:GetItemModule()
  return {
    GetDNASeasonAsset = function()
      return {
        IsContainerSlotValid = function()
          return true
        end
      }
    end,
    GetContainer = function(_, ContainerType, PageIndex)
      if ContainerType == Types.Bag and 1 == PageIndex then
        return {
          SlotList = {
            [1] = "bag"
          }
        }
      end
    end
  }
end

function Model:GetCraftView(State)
  return require(Prefix .. "Model.DNASeasonBagCraftModel").GetView(self, State)
end

package.loaded[Prefix .. "Model.DNASeasonBagModel"] = Model
package.loaded[Prefix .. "Model.DNASeasonBagData"] = {}
package.loaded[Prefix .. "Model.DNASeasonBagDetailModel"] = {}
package.loaded["Utils.DNASeasonUtils"] = {}
package.loaded["Utils.DNASeasonItemUtils"] = {
  GetDNASeasonEquipBreakdownConfig = function(Rarity, Score)
    return {
      RarityId = Rarity,
      TierId = Score,
      PriceId = 100,
      Price = 10,
      ItemId = {101},
      ItemCount = {2}
    }, Score
  end
}
local UI = {}

function UI.Get(Owner, Name)
  return Owner[Name]
end

function UI.GetCraftItemDisabledReason()
  return nil
end

function UI.UnbindAll()
end

function UI.UnbindTabs()
end

function UI.BindNamed()
end

function UI.InitTabs(Widget, Tabs, Owner, Callback, Options)
  Widget.Tabs, Widget.Callback, Widget.Owner, Widget.Options = Tabs, Callback, Owner, Options
  local ItemClass = require("BluePrints.UI.WBP.Common.Tab.Widget.WBP_Com_TabSubItem01_P_C")
  local Items = {}
  for Index, Info in ipairs(Tabs) do
    local Item = setmetatable({
      Text_SubTab = {
        SetText = function()
        end
      },
      PlayAnimation = function(_, Animation)
        assert(Animation, "unexpected missing animation")
      end,
      SetRenderOpacity = function(Self, Value)
        Self.Opacity = Value
      end
    }, {__index = ItemClass})
    Item:Update(Index, Info, "PC")
    Items[Index] = Item
  end
  Widget.List_Tab = {
    GetChildAt = function(_, Index)
      return Items[Index + 1]
    end
  }
end

package.loaded[Prefix .. "Common.DNASeasonBagUI"] = UI
package.loaded[Prefix .. "Common.DNASeasonBagListUI"] = {
  New = function()
    return {}
  end,
  Clear = function()
  end
}
local Controller = require(Prefix .. "Controller.DNASeasonBagController")
local Craft = require(Prefix .. "Model.DNASeasonBagCraftModel")
local View = require(Prefix .. "View.WBP_Season_Bag_Base_C")
local CraftStash = require(Prefix .. "Widget.WBP_Season_Bag_CraftStash_C")
local Calls, Passed = {}, 0

local function Eq(A, B)
  assert(A == B, "expected " .. tostring(B) .. ", got " .. tostring(A))
end

local function Reset(DungeonId)
  Calls = {}
  Avatar = {}
  for _, Name in ipairs({
    "DNASeasonEquipSell",
    "DNASeasonEquipBreakdown",
    "DNASeasonMoveItem",
    "DNASeasonItemContainerSort"
  }) do
    Avatar[Name] = function(_, Callback, ...)
      Calls[#Calls + 1] = {
        Name = Name,
        Args = {
          ...
        }
      }
      Callback(ErrorCode.RET_SUCCESS)
    end
  end
  DataMgr = {
    Dungeon = {
      [101] = {
        DungeonType = Const.DungeonType.Rift
      },
      [102] = {
        DungeonType = Const.DungeonType.NestBoss
      },
      [103] = {DungeonType = "Normal"},
      [104] = {DungeonType = "Normal"}
    },
    DNASeasonCommissions = {
      [103] = {}
    },
    Resource = {
      [100] = {Icon = "coin"},
      [101] = {Icon = "material"}
    }
  }
  GameState = {
    DungeonId = DungeonId,
    IsDNASeasonDungeon = function(Self)
      return DataUtils.IsSeasonDungeon(Self.DungeonId)
    end
  }
  Controller.bInited, Controller.BagView, Controller.bSeasonDungeon = false, nil, nil
  assert(Controller:Init())
  Controller:ConfigureView({})
end

local function Test(Name, Body)
  Body()
  Passed = Passed + 1
  print("PASS " .. Name)
end

Test("formal open forwards owner and options and prevents duplicate opens", function()
  Reset(104)
  local Owner, Options, Opened = {}, {TitleName = "test"}, {bAttached = true}
  local Opens = 0
  
  function OpenViewStub(Context, Name, PassedOwner, PassedOptions)
    Opens = Opens + 1
    Eq(Context, Owner)
    Eq(Name, "DNASeasonBag")
    Eq(PassedOwner, Owner)
    Eq(PassedOptions, Options)
    local Reentrant, Reason = Controller:OpenBag({}, Owner)
    Eq(Reentrant, nil)
    Eq(Reason, Common.Reason.ViewOpening)
    return Opened
  end
  
  Eq(Controller:OpenBag(Options, Owner), Opened)
  Eq(Controller.BagView, Opened)
  Eq(Controller:OpenBag({}, Owner), Opened)
  Eq(Opens, 1)
  Controller:ReleaseBagView(Opened)
  Eq(Controller.BagView, nil)
end)
Test("failed formal open restores guard and closes failed initialization", function()
  Reset(104)
  
  function OpenViewStub()
    error("open failure")
  end
  
  Eq(pcall(Controller.OpenBag, Controller, {}, {}), false)
  Eq(Controller.bOpeningBag, false)
  
  function OpenViewStub()
    return {bClosing = true, InitFailureReason = "failure"}
  end
  
  local Opened, Reason = Controller:OpenBag({}, {})
  Eq(Opened, nil)
  Eq(Reason, "failure")
  Eq(Controller.BagView, nil)
  
  function OpenViewStub()
    return nil
  end
  
  Opened, Reason = Controller:OpenBag({}, {})
  Eq(Opened, nil)
  Eq(Reason, Common.Reason.ViewCreateFailed)
  local Fake = {
    Init = function()
      return false, "init failure"
    end,
    Close = function(Self)
      Self.closed = true
    end
  }
  View.OnLoaded(Fake, {}, {})
  Eq(Fake.InitFailureReason, "init failure")
  Eq(Fake.closed, true)
end)
Test("asynchronous load keeps the view guarded and releases a failed view", function()
  Reset(104)
  local Pending = {bAttached = false}
  
  function OpenViewStub(Context, Name, Owner, Options)
    Eq(Context, GWorld.GameInstance)
    Eq(Owner, GWorld.GameInstance)
    return Pending
  end
  
  Eq(Controller:OpenBag({}), Pending)
  Eq(Controller.BagView, Pending)
  local Opened, Reason = Controller:OpenBag({})
  Eq(Opened, nil)
  Eq(Reason, Common.Reason.ViewOpening)
  
  function Pending.Init()
    return false, "async failure"
  end
  
  function Pending.Close(Self)
    Self.bClosing = true
    Controller:ReleaseBagView(Self)
  end
  
  View.OnLoaded(Pending, GWorld.GameInstance, {})
  Eq(Pending.InitFailureReason, "async failure")
  Eq(Controller.BagView, nil)
end)
Test("season predicate covers rift, nest and commissions only", function()
  for _, Id in ipairs({
    101,
    102,
    103
  }) do
    Reset(Id)
    Eq(Controller:IsRecycleOnly(), true)
  end
  Reset(104)
  Eq(Controller:IsRecycleOnly(), false)
  GameState = nil
  Eq(Controller:IsSeasonDungeon(), false)
end)
Test("view opens recycle in dungeon and stash outside", function()
  Reset(101)
  Controller.CraftType = Common.CraftType.Punch
  View.OnClickCraftStash({})
  Eq(Controller.LeftPanel, Common.LeftPanel.Craft)
  Eq(Controller.CraftType, Common.CraftType.Sell)
  View.OnClickCraftStash({})
  Eq(Controller.LeftPanel, Common.LeftPanel.None)
  Reset(104)
  View.OnClickCraftStash({})
  Eq(Controller.LeftPanel, Common.LeftPanel.Stash)
end)
Test("tab model locks stash and all non-recycle functions", function()
  Reset(101)
  
  local function Tab()
    return {
      SelectTab = function(Self, Index)
        Self.CurrentTab = Index
      end
    }
  end
  
  local Widget = setmetatable({
    Tab = Tab(),
    SubTab = Tab()
  }, {__index = CraftStash})
  Widget:Initialize()
  Widget:Init({})
  Eq(Widget.MainTab.Tabs[1].IsLocked, true)
  Eq(Widget.MainTab.Tabs[2].IsLocked, nil)
  for Index, TabInfo in ipairs(Widget.CraftTab.Tabs) do
    Eq(TabInfo.IsLocked, 1 ~= Index and true or nil)
  end
  Eq(Widget.MainTab.List_Tab:GetChildAt(0).Opacity, 0.45)
  Eq(Widget.CraftTab.List_Tab:GetChildAt(1).Opacity, 0.45)
  Eq(Widget.CraftTab.Tabs[1].Text, Common.TextMap.DungeonRecycle)
  Widget:RefreshTabs(Controller:GetState())
  Eq(Widget.MainTab.CurrentTab, 2)
  Eq(Widget.CraftTab.CurrentTab, 1)
  Reset(104)
  local Other = setmetatable({
    Tab = Tab(),
    SubTab = Tab()
  }, {__index = CraftStash})
  Other:Initialize()
  Other:Init({})
  Eq(Other.MainTab.Tabs[1].IsLocked, nil)
  for _, TabInfo in ipairs(Other.CraftTab.Tabs) do
    Eq(TabInfo.IsLocked, nil)
  end
end)
Test("original text tab keeps sizing and refuses locked selections", function()
  Reset(101)
  local Tip
  UIConst = {Tip_CommonToast = "toast"}
  
  function UIManager()
    return {
      ShowUITip = function(_, Kind, Text)
        Eq(Kind, "toast")
        Tip = Text
      end
    }
  end
  
  local Tabs = {
    SelectTab = function()
    end
  }
  local Widget = setmetatable({
    Tab = Tabs,
    SubTab = {}
  }, {__index = CraftStash})
  Widget:Initialize()
  Widget:Init({})
  local Item = Widget.MainTab.List_Tab:GetChildAt(0)
  Eq(type(Item.SetFitSize), "function")
  Eq(Item.Lock, nil)
  Eq(Item.Opacity, 0.45)
  Item:SetSwitchOn(true)
  Eq(Item.IsOn, nil)
  Eq(Tip, Common.ReasonText.DungeonRestricted)
end)
Test("warehouse and non-recycle tabs reject direct controller calls", function()
  Reset(101)
  local Ok, Reason = Controller:SetLeftPanel(Common.LeftPanel.Stash)
  Eq(Ok, false)
  Eq(Reason, Common.Reason.DungeonRestricted)
  for _, Kind in ipairs({
    "Punch",
    "Enchant",
    "Temper",
    "FinalForge"
  }) do
    Ok, Reason = Controller:SetCraftType(Kind)
    Eq(Ok, false)
    Eq(Reason, Common.Reason.DungeonRestricted)
  end
  Ok, Reason = Controller:SelectPage(Types.Stash, 1)
  Eq(Ok, false)
  Eq(Reason, Common.Reason.DungeonRestricted)
  Ok, Reason = Controller:SelectSlot(Types.Stash, 1, 1)
  Eq(Ok, false)
  Eq(Reason, Common.Reason.DungeonRestricted)
  Eq(Controller:SetLeftPanel(Common.LeftPanel.Craft), true)
  Eq(Controller:SetCraftType("Sell"), true)
  Controller.CraftType, Controller.RecycleUids = "Punch", {"stash"}
  Eq(Controller:SetLeftPanel(Common.LeftPanel.Craft), true)
  Eq(Controller.CraftType, "Sell")
  Eq(#Controller.RecycleUids, 0)
end)
Test("all non-recycle craft requests are blocked before RPC", function()
  Reset(101)
  for _, Operation in ipairs({
    "UnlockStash",
    "PunchAdd",
    "PunchInlay",
    "PunchDetach",
    "Enchant",
    "EnchantSelect",
    "Temper",
    "Masterwork"
  }) do
    local Ok, Reason = Controller:SendOperation(Operation, function()
      error("unexpected RPC")
    end)
    Eq(Ok, false)
    Eq(Reason, Common.Reason.DungeonRestricted)
  end
  Eq(#Calls, 0)
end)
Test("direct socket and enchant paths cannot bypass the restriction", function()
  Reset(101)
  for _, Mode in ipairs({
    "Add",
    "Inlay",
    "Detach"
  }) do
    Controller.PunchMode = Mode
    Controller.SocketIndex, Controller.InlayItemUid = 1, "inlay"
    Controller.InlayPreviewUids = {
      [1] = "inlay"
    }
    local Ok, Reason = Controller:RequestPunch("bag")
    Eq(Ok, false)
    Eq(Reason, Common.Reason.DungeonRestricted)
  end
  local HasDetail = Controller.HasDetailConfiguration
  
  function Controller.HasDetailConfiguration()
    return true
  end
  
  local Ok, Reason = Controller:RequestEnchant("bag")
  Eq(Ok, false)
  Eq(Reason, Common.Reason.DungeonRestricted)
  Controller.EnchantCandidates = {
    ItemUid = "bag",
    Affixes = {
      {AffixId = 123}
    }
  }
  Ok, Reason = Controller:RequestSelectEnchantAffix(123)
  Eq(Ok, false)
  Eq(Reason, Common.Reason.DungeonRestricted)
  Controller.HasDetailConfiguration = HasDetail
  Eq(#Calls, 0)
end)
Test("warehouse moves, sort, unlock and favorite cannot bypass UI", function()
  Reset(101)
  
  local function Blocked(Ok, Reason)
    Eq(Ok, false)
    Eq(Reason, Common.Reason.DungeonRestricted)
  end
  
  Blocked(Controller:RequestMoveItem(SlotByUid.bag, {
    ContainerType = Types.Stash,
    PageIndex = 1,
    SlotIndex = 2
  }))
  Blocked(Controller:RequestMoveItem(SlotByUid.stash, {
    ContainerType = Types.Bag,
    PageIndex = 1,
    SlotIndex = 2
  }))
  Blocked(Controller:RequestSort(Types.Stash, 1))
  Blocked(Controller:RequestUnlockStashPage(1))
  Blocked(Controller:RequestSetFavorite(SlotByUid.stash, true))
  Blocked(Controller:RequestSecondaryAction(SlotByUid.stash))
  Eq(#Calls, 0)
  Eq(Controller:RequestSort(Types.Bag, 1), true)
  Eq(Calls[1].Name, "DNASeasonItemContainerSort")
end)
Test("recycle accepts backpack and rejects stale warehouse selections", function()
  Reset(101)
  Eq(Craft.GetRecycleSelection(Model, "bag", true), SlotByUid.bag)
  local Item, Reason = Craft.GetRecycleSelection(Model, "stash", true)
  Eq(Item, nil)
  Eq(Reason, Common.Reason.DungeonRestricted)
  Controller.RecycleUids = {"bag", "stash"}
  local Ok
  Ok, Reason = Controller:RequestRecycle()
  Eq(Ok, false)
  Eq(Reason, Common.Reason.DungeonRestricted)
  Eq(#Calls, 0)
  Controller.RecycleUids = {"bag"}
  Eq(Controller:RequestRecycle(), true)
  Eq(Calls[1].Name, "DNASeasonEquipBreakdown")
  Eq(Calls[1].Args[1][1], "bag")
  Controller.RecycleMode = Common.RecycleMode.Sell
  Eq(Controller:RequestRecycle(), true)
  Eq(Calls[2].Name, "DNASeasonEquipSell")
  Eq(Calls[2].Args[1][1], "bag")
end)
Test("recycle confirmation sends only after confirming and only once", function()
  Reset(101)
  Controller.RecycleUids = {"bag"}
  Controller.BagView = {
    ReportRequestResult = function(_, Ok)
      Eq(Ok, true)
    end
  }
  DataMgr.CommonPopupUIContext = {
    [100457] = {Style = "Recycle"}
  }
  DataMgr.CommonPopupUIStyle = {
    Recycle = {}
  }
  local Params
  
  function Controller.OpenPopUp(_, Owner, PopupId, Given)
    Eq(Owner, Controller.BagView)
    Eq(PopupId, 100457)
    Params = Given
    return {}
  end
  
  Eq(Controller:OpenRecycleConfirm(), true)
  Eq(#Calls, 0)
  local Ok, Reason = Controller:OpenRecycleConfirm()
  Eq(Ok, false)
  Eq(Reason, Common.Reason.Busy)
  Params.RightCallbackFunction()
  Eq(#Calls, 1)
  Eq(Calls[1].Name, "DNASeasonEquipBreakdown")
  Params.RightCallbackFunction()
  Eq(#Calls, 1)
  Controller.OpenPopUp = nil
end)
Test("leaving dungeon restores warehouse and craft behavior on reopening", function()
  Reset(101)
  GameState.DungeonId = 104
  Eq(Controller:IsRecycleOnly(), true)
  Controller:ConfigureView({})
  Eq(Controller:IsRecycleOnly(), false)
  Eq(Controller:SetLeftPanel(Common.LeftPanel.Stash), true)
  Eq(Controller:SetCraftType(Common.CraftType.Punch), true)
  Eq(Craft.GetRecycleSelection(Model, "stash", false), SlotByUid.stash)
  local Sent = false
  Eq(Controller:SendOperation("Masterwork", function(Callback)
    Sent = true
    Callback(ErrorCode.RET_SUCCESS)
  end), true)
  Eq(Sent, true)
end)
Test("battle shortcut dispatches only in season dungeon", function()
  local File = assert(io.open("Content/Script/BluePrints/UI/WBP/Battle/WBP_Battle_C.lua", "rb"))
  local Source = File:read("*a")
  File:close()
  Source = Source:gsub("\r\n", "\n")
  local Function = assert(Source:match([[
(function WBP_Battle_C:OpenDNASeasonBag%(%)
.-
end)]]))
  local Battle = {}
  assert(load(Function, "battle shortcut", "t", setmetatable({WBP_Battle_C = Battle}, {
    __index = _G
  })))()
  local Action
  local Hud = setmetatable({
    OpenSystemByAction = function(_, Name)
      Action = Name
    end
  }, {__index = Battle})
  Reset(104)
  Hud:OpenDNASeasonBag()
  Eq(Action, nil)
  Reset(101)
  Hud:OpenDNASeasonBag()
  Eq(Action, "OpenDNASeasonBag")
end)
print("OFFLINE SEASON DUNGEON BAG PASS: " .. Passed)
