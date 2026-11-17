package.path = "Content/Script/?.lua;" .. package.path
local Executor = require("Test.Remote.Executor")
local gi, world = {}, {}

local function call(bridge, command, now, fields, target)
  fields = fields or {}
  fields.command = command
  return bridge(fields, now, target or world, {})
end

local function result(bridge, id)
  return call(bridge, "get_result", 1, {execution_id = id})
end

local count = 0

local function test(fn)
  fn()
  count = count + 1
end

test(function()
  local bridge = Executor.New(gi)
  local id = call(bridge, "execute_lua", 0, {
    code = [[
ctx:Step("start")
ctx:WaitUntil(function() return ctx.GameInstance.ready end, 3)
ctx:Assert(ctx.World ~= nil)
return {done = true}
]]
  }).execution_id
  call(bridge, "tick", 0)
  assert(result(bridge, id).status == "running")
  gi.ready = true
  call(bridge, "tick", 1)
  local r = result(bridge, id)
  assert(r.status == "succeeded" and r.result.done and r.steps[1] == "start")
end)
test(function()
  local bridge = Executor.New(gi)
  local id = call(bridge, "execute_lua", 0, {
    code = "error('boom')"
  }).execution_id
  call(bridge, "tick", 0)
  local r = result(bridge, id)
  assert(r.status == "failed" and r.error:find("boom") and r.error:find("stack traceback"))
end)
test(function()
  local bridge = Executor.New(gi)
  local id = call(bridge, "execute_lua", 0, {
    code = "ctx:WaitUntil(function() return false end)",
    timeout = 1
  }).execution_id
  call(bridge, "tick", 0)
  call(bridge, "tick", 1)
  assert("timeout" == result(bridge, id).status)
end)
test(function()
  local bridge = Executor.New(gi)
  local id = call(bridge, "execute_lua", 0, {
    code = "ctx:WaitUntil(function() return false end, 0.5)"
  }).execution_id
  call(bridge, "tick", 0)
  call(bridge, "tick", 1)
  assert(result(bridge, id).status == "failed")
end)
test(function()
  local bridge = Executor.New(gi)
  local id = call(bridge, "execute_lua", 0, {
    code = "local t = {}; t.self = t; t.fn = function() end; return t"
  }).execution_id
  call(bridge, "tick", 0)
  local r = result(bridge, id)
  assert(r.result.self == "<cycle>" and r.result.fn == "<function>")
end)
test(function()
  local bridge = Executor.New(gi)
  local id = call(bridge, "execute_lua", 0, {
    code = "coroutine.yield(); error('must not resume')"
  }).execution_id
  call(bridge, "tick", 0)
  local newWorld = {}
  call(bridge, "tick", 1, nil, newWorld)
  assert(result(bridge, id).status == "cancelled")
end)
test(function()
  local a, b = Executor.New({}), Executor.New({})
  local id = call(a, "execute_lua", 0, {
    code = "coroutine.yield(); return 7"
  }).execution_id
  assert(not pcall(function()
    call(a, "execute_lua", 0, {code = "return 8"})
  end))
  assert(call(b, "describe", 0).status == "idle")
  call(a, "tick", 0)
  call(a, "tick", 1)
  assert(7 == result(a, id).result)
  assert(not pcall(function()
    call(b, "execute_lua", 0, {code = "invalid @@"})
  end))
end)
test(function()
  local bridge = Executor.New(gi)
  local id = call(bridge, "execute_lua", 0, {
    code = "local t = {}\nfor i = 1, 128 do t[i] = string.rep(\"小薇\", 1000) end\nreturn {many = t, binary = string.char(255), nested = {{{{{{{1}}}}}}}}\n"
  }).execution_id
  call(bridge, "tick", 0)
  local r = result(bridge, id)
  assert(r.status == "succeeded")
  local bytes = 0
  
  local function visit(value)
    if type(value) == "string" then
      assert(utf8.len(value))
      bytes = bytes + #value
    elseif type(value) == "table" then
      for key, item in pairs(value) do
        visit(key)
        visit(item)
      end
    end
  end
  
  visit(r.result)
  assert(bytes <= 32768)
end)
test(function()
  local bridge = Executor.New(gi)
  local manager = {
    GetUIObj = function()
      return gi.ui
    end
  }
  local created = bridge({
    command = "execute_lua",
    code = "return ctx:WaitUI('Root.Child', 2).answer"
  }, 0, world, manager)
  bridge({command = "tick"}, 0, world, manager)
  gi.ui = {
    Child = {answer = 9}
  }
  bridge({command = "tick"}, 1, world, manager)
  assert(9 == result(bridge, created.execution_id).result)
end)
test(function()
  local UI = require("Test.Remote.UIHelpers")
  local common = {
    OnBtnClicked = function(self)
      self.clicked = true
    end
  }
  package.loaded["BluePrints.UI.UI_PC.Common.Common_Button.Common_Button_PC"] = common
  UE4 = {
    UButton = {
      StaticClass = function()
        return "button"
      end
    }
  }
  local widget = {
    GetIsEnabled = function()
      return true
    end,
    IsVisible = function()
      return true
    end,
    IsA = function()
      return true
    end,
    OnClicked = {
      Broadcast = function(self)
        self.called = true
      end
    }
  }
  UI.Click(widget)
  assert(widget.OnClicked.called)
  
  function widget.IsA()
    return false
  end
  
  assert(not pcall(UI.Click, widget))
  widget.OnBtnClicked = common.OnBtnClicked
  UI.Click(widget)
  assert(widget.clicked)
  
  function widget.GetIsEnabled()
    return false
  end
  
  assert(not pcall(UI.Click, widget))
end)
print("Lua remote executor: " .. count .. " tests passed")
