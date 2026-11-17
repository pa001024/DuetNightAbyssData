local UI = require("Test.Remote.UIHelpers")
local M = {}

function M.Text(value, limit)
  local text = tostring(value)
  if not utf8.len(text) then
    text = "<invalid utf8>"
  end
  if limit <= 0 then
    return ""
  end
  if limit >= #text then
    return text
  end
  return text:sub(1, utf8.offset(text, 0, limit + 1) - 1)
end

function M.New(gi, world, manager, task)
  local ctx = {
    GameInstance = gi,
    World = world,
    UIManager = manager,
    Params = task.params
  }
  
  function ctx:Assert(value, message)
    assert(value, message or "assertion failed")
    return value
  end
  
  function ctx:Step(message)
    assert(#task.steps < 128, "step limit exceeded")
    task.steps[#task.steps + 1] = M.Text(message, 512)
  end
  
  function ctx:WaitUntil(predicate, seconds)
    local deadline = math.min(task.deadline, task.now + (seconds or 10))
    while true do
      local value = predicate()
      if value then
        return value
      end
      assert(deadline > task.now, "condition wait timed out")
      coroutine.yield()
    end
  end
  
  function ctx:WaitUI(path, seconds)
    return self:WaitUntil(function()
      return UI.GetUI(self.UIManager, path)
    end, seconds)
  end
  
  function ctx:GetUI(path)
    return UI.GetUI(self.UIManager, path)
  end
  
  function ctx:Click(widget)
    UI.Click(widget)
  end
  
  return ctx
end

return M
